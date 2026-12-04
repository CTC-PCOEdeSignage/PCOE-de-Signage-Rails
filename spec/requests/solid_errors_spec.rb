require "rails_helper"

RSpec.describe "Solid Errors", type: :request do
  it "records reported errors with the current admin user" do
    sign_in create(:admin_user, email: "sysadmin@example.com")
    allow_any_instance_of(RoomsController).to receive(:index) do |controller|
      Rails.error.report(RuntimeError.new("boom"), handled: true)
      controller.head :ok
    end

    get rooms_path

    occurrence = SolidErrors::Occurrence.last
    expect(occurrence.error.message).to eq("boom")
    expect(occurrence.context["admin_user"]).to eq("sysadmin@example.com")
  end

  it "requires an admin to view the dashboard" do
    get "/solid_errors"
    expect(response).to redirect_to("/admin/login")
  end
end
