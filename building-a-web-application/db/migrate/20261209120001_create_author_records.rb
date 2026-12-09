class CreateAuthorRecords < ActiveRecord::Migration[8.1]
  def change
    Sequent::Support::Database.with_search_path(Sequent.configuration.view_schema_name) do
      create_table :author_records do |t|
        t.uuid :aggregate_id, null: false, index: {unique: true}
        t.text :name
        t.text :email
      end
    end
  end
end
