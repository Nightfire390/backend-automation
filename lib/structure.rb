module Skeleton  
  BASE_DIR = __dir__ + '/skeleton'
  module Model
    PATH = BASE_DIR + '/model'
    MONGODB = PATH + '/mongo.js.erb'
  end
  module Route
    PATH = BASE_DIR + '/route'
    AUTHENTICATE = PATH + '/auth.js.erb'
    REGISTER = PATH + '/register.js.erb'
    SOCIAL_AUTH = PATH + '/social_auth.js.erb'
    PRODUCT_LIST = PATH + '/product.js.erb'
  end
  module Misc
    PATH = BASE_DIR + '/misc'
    PACKAGE = PATH + '/package.json.erb'
    APP = PATH + '/app.js.erb'
  end
  module Service
    PATH = BASE_DIR + '/service'
    EMAIL = PATH + '/e-mail.js.erb'
  end
end

module Bit
  BASE_DIR = __dir__ + '/bits'
  MONGODB = BASE_DIR + '/mongo_bit.js'
  AUTH = BASE_DIR + '/auth_bit.js'
end

module Tree
  MODEL = '/model'
  ROUTE = '/route'
  SERVICE  = '/service'
  MIDDLEWARE = '/middleware'
end

module Dependency
  GENERAL = %w[express cors dotenv path]
  AUTHENTICATE = ['bcrypt', 'express-session']
  REGISTER = []
  SOCIAL_AUTH = []
end
