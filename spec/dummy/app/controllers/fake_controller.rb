class FakeController < ActionController::Base
  def show
    render plain: 'Foo'
  end

  def index
    param! :sort, String, in: %w[asc desc], default: 'asc', transform: :downcase
    param! :page, Integer, default: 1
    param! :tags, Array

    render plain: 'index'
  end

  def new
    render plain: 'new'
  end

  def edit
    param! :book, Hash, required: true do |b|
      b.param! :title, String, required: true
      b.param! :author, Hash do |a|
        a.param! :first_name, String, required: true
        a.param! :last_name, String, required: true
        a.param! :age, Integer, required: true
      end
      b.param! :price, BigDecimal, required: true
    end
    render plain: :book
  end

  def nested_array
    param! :filter, Hash, default: {} do |f|
      f.param! :state, Array
    end

    render plain: :nested_array
  end

  def nested_array_optional_element
    param! :filter, Hash, default: {} do |f|
      f.param! :state, Array do |s, idx|
        s.param! idx, String
      end
    end

    render plain: :nested_array_optional_element
  end

  def nested_array_required_element
    param! :filter, Hash, default: {} do |f|
      f.param! :state, Array do |s, idx|
        s.param! idx, String, required: true
      end
    end

    render plain: :nested_array_required_element
  end

  def ary
    param! :my_array, Array

    render plain: :array
  end

  def array_optional_element
    param! :my_array, Array do |s, idx|
      s.param! idx, String
    end

    render plain: :array
  end

  def array_required_element
    param! :my_array, Array do |s, idx|
      s.param! idx, String, required: true
    end

    render plain: :array
  end

  def upload
    param! :document, String
    param! :book, Hash do |b|
      b.param! :cover, Hash
    end
    param! :attachments, Array do |a, idx|
      a.param! idx, String
    end

    render plain: :upload
  end

  def null_bytes
    param! :q, String
    param! :raw, String, allow_null_bytes: true
    param! :book, Hash do |b|
      b.param! :title, String
    end

    render plain: :null_bytes
  end
end
