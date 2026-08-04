module TableSchema
  class Constraints
    module Pattern
      def check_pattern
        constraint = ->(value) { value.match(/#{@constraints[:pattern]}/) }
        valid = if @field.type == 'yearmonth'
                  constraint.call(Date.new(@value[:year], @value[:month]).strftime('%Y-%m'))
                else
                  constraint.call(@value.is_a?(String) ? @value : @value.to_json)
                end

        unless valid
          raise TableSchema::ConstraintError.new("The value for the field `#{@field[:name]}` must match the pattern")
        end

        true
      end
    end
  end
end
