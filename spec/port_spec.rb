RSpec.describe Shmactor::Port do
  shared_examples "a Ractor::Port-like object" do
    let(:ractor_port_like) { ractor_like_class::Port.new }

    it "can do typical ractor port operations" do
      ractor_port_like << 10
      ractor_port_like << 100

      expect(ractor_port_like.receive).to eq(10)
      expect(ractor_port_like.receive).to eq(100)
    end

    describe "#close" do
      context "when reading from a closed port" do
        it "raises" do
          ractor_port_like << 10

          expect(ractor_port_like.receive).to eq(10)

          ractor_port_like.close

          expect {
            ractor_port_like.receive
          }.to raise_error(ractor_like_class::ClosedError)
        end
      end
    end
  end

  context "when working with Ractor" do
    let(:ractor_like_class) { Ractor }

    it_behaves_like "a Ractor::Port-like object"
  end

  context "when working with Shmactor" do
    let(:ractor_like_class) { Shmactor }

    it_behaves_like "a Ractor::Port-like object"
  end
end
