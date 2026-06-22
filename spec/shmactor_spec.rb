RSpec.describe Shmactor do
  it "is a subclass of Thread" do
    shmactor = described_class.new { 100 }

    expect(shmactor).to be_a(Thread)
  end
end
