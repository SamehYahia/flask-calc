from flask import Flask, jsonify, request

app = Flask(__name__)

@app.route('/calculate/<operation>/<int:n1>/<int:n2>', methods=['GET'])
def calculate(operation, n1, n2):
    # استخدام قاموس (Dictionary) بدل الـ If-Else الكتير (Clean Code)
    ops = {
        'add': n1 + n2,
        'sub': n1 - n2,
        'mul': n1 * n2,
        'div': n1 / n2 if n2 != 0 else "Error: Division by zero"
    }
    
    result = ops.get(operation, "Invalid Operation")
    
    if isinstance(result, str) and "Error" in result:
        return jsonify({"error": result, "status": 400}), 400
        
    return jsonify({
        "input": {"num1": n1, "num2": n2, "op": operation},
        "result": result,
        "status": 200
    })

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)