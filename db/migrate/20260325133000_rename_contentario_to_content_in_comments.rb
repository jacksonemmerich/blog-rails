class RenameContentarioToContentInComments < ActiveRecord::Migration[8.1]
  def up
    rename_column :comments, :contentário, :content
    change_column :comments, :content, :text
  end

  def down
    rename_column :comments, :content, :contentário
    change_column :comments, :contentário, :text
  end
end