class CreatePostRecords < ActiveRecord::Migration[8.1]
  def change
    Sequent::Support::Database.with_search_path(Sequent.configuration.view_schema_name) do
      create_table :post_records do |t|
        t.uuid :aggregate_id, null: false, index: {unique: true}
        t.uuid :author_aggregate_id
        t.text :title
        t.text :content
      end
    end
  end
end
