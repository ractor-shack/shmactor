RSpec.describe Shmactor do
  it "is a subclass of Thread" do
    shmactor = described_class.new { 100 }

    expect(shmactor).to be_a(Thread)
  end

  shared_examples "a Ractor-like object" do
    let(:ractor_like) do
      ractor_like_class.new do
        value = nil

        return_port = receive

        loop do
          case receive
          in :set, new_value
            value = new_value
          in :get
            return_port << value
          in :close
            break
          end
        end

        value
      end
    end

    it "can do typical ractor operations" do
      return_port = ractor_like_class::Port.new
      ractor_like << return_port

      ractor_like << [:set, 10]
      ractor_like << :get
      expect(return_port.receive).to eq(10)

      ractor_like << [:set, 100]
      ractor_like << :get
      expect(return_port.receive).to eq(100)

      ractor_like << :close

      expect(ractor_like.join.value).to eq(100)
    end
  end

  context "when working with Ractor" do
    let(:ractor_like_class) { Ractor }

    it_behaves_like "a Ractor-like object"
  end

  context "when working with Shmactor" do
    let(:ractor_like_class) { described_class }

    it_behaves_like "a Ractor-like object"
  end
end
