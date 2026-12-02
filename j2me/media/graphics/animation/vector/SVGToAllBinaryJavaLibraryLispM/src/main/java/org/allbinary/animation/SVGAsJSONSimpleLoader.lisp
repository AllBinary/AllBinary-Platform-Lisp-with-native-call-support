;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.animation

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass SVGAsJSONSimpleLoader (JObject)
  ((f_graphicsStrings :initform nil)
   (f_shapeTypeFactory :initform nil)
   (f_KEY_SVG :initform nil)
   (f_KEY_X1 :initform nil)
   (f_KEY_Y1 :initform nil)
   (f_KEY_X2 :initform nil)
   (f_KEY_Y2 :initform nil)
   (f_KEY_CX :initform nil)
   (f_KEY_CY :initform nil)
   (f_KEY_R :initform nil)
   (f_KEY_X :initform nil)
   (f_KEY_Y :initform nil)
   (f_ERROR_PARSE_SVG_JSON :initform nil)
   (f_ERROR_MISSING_KEY_PREFIX :initform nil)
   (f_ERROR_INVALID_NUMBER_PREFIX :initform nil)
   (f_ERROR_EXPECTED_OBJECT_PREFIX :initform nil)
   (f_EMPTY_POINTS :initform nil)
   (f_SHAPE_SEPARATOR :initform nil)
   (f_CIRCLE_SEGMENTS :initform 0)))

(defvar SVGAsJSONSimpleLoader.jcell_instance :jnone)
(defun SVGAsJSONSimpleLoader.jstatic_instance ()
  (when (eq SVGAsJSONSimpleLoader.jcell_instance :jnone) (setf SVGAsJSONSimpleLoader.jcell_instance (SVGAsJSONSimpleLoader.jnew_0)))
  SVGAsJSONSimpleLoader.jcell_instance)
(defun (setf SVGAsJSONSimpleLoader.jstatic_instance) (value) (setf SVGAsJSONSimpleLoader.jcell_instance value))

(defun SVGAsJSONSimpleLoader.jnew_0 ()
  (let ((this (make-instance 'SVGAsJSONSimpleLoader)))
    (SVGAsJSONSimpleLoader.jinit_0 this)
    this))

(defun SVGAsJSONSimpleLoader.jinit_0 (this)
    (setf (slot-value this 'f_graphicsStrings) (GraphicsStrings.jm_getInstance_0))
    (setf (slot-value this 'f_shapeTypeFactory) (ShapeTypeFactory.jm_getInstance_0))
    (setf (slot-value this 'f_KEY_SVG) "svg")
    (setf (slot-value this 'f_KEY_X1) "x1")
    (setf (slot-value this 'f_KEY_Y1) "y1")
    (setf (slot-value this 'f_KEY_X2) "x2")
    (setf (slot-value this 'f_KEY_Y2) "y2")
    (setf (slot-value this 'f_KEY_CX) "cx")
    (setf (slot-value this 'f_KEY_CY) "cy")
    (setf (slot-value this 'f_KEY_R) "r")
    (setf (slot-value this 'f_KEY_X) (slot-value (PositionStrings.jm_getInstance_0) 'f_X))
    (setf (slot-value this 'f_KEY_Y) (slot-value (PositionStrings.jm_getInstance_0) 'f_Y))
    (setf (slot-value this 'f_ERROR_PARSE_SVG_JSON) "Unable to parse SVG JSON")
    (setf (slot-value this 'f_ERROR_MISSING_KEY_PREFIX) "Missing key: ")
    (setf (slot-value this 'f_ERROR_INVALID_NUMBER_PREFIX) "Invalid number for key: ")
    (setf (slot-value this 'f_ERROR_EXPECTED_OBJECT_PREFIX) "Expected object for: ")
    (setf (slot-value this 'f_EMPTY_POINTS) (PrimitiveIntUtil.jm_getTwoDimensionalArrayInstance_0))
    (setf (slot-value this 'f_SHAPE_SEPARATOR) (vector 1000 1000))
    (setf (slot-value this 'f_CIRCLE_SEGMENTS) 16)
  this)

    
(defun SVGAsJSONSimpleLoader.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (SVGAsJSONSimpleLoader.jstatic_instance)))))

    
(unless (fboundp 'jm_load_1) (defgeneric jm_load_1 (this p1)))
(defmethod jm_load_1 ((this SVGAsJSONSimpleLoader) _svgAsJson)
  (declare (ignorable this _svgAsJson))
  (let (_root _svgValue _svg _pointVector _objectArray _size _key _value _index)
  (declare (ignorable _root _svgValue _svg _pointVector _objectArray _size _key _value _index))
    (block jreturn
        (if (null _svgAsJson)
            (progn
            (return-from jreturn (slot-value this 'f_EMPTY_POINTS))))
        (handler-case (progn
            (setf _root (JSONObject.jnew_1 _svgAsJson))
            (setf _svgValue (jm_opt_1 _root (slot-value this 'f_KEY_SVG)))
            (setf _svg (if (null _svgValue) _root (jm_asObject_2 this _svgValue (slot-value this 'f_KEY_SVG))))
            (setf _pointVector (BasicArrayListD.jnew_0))
            (setf _objectArray (jm_keysAsArray_0 _svg))
            (setf _size (length _objectArray))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (setf _key (aref _objectArray _index))
                (setf _value (jm_opt_1 _svg _key))
                (if (eq (slot-value (slot-value this 'f_shapeTypeFactory) 'f_KEY_LINE) _key)
                    (progn
                    (jm_addShapes_3 this _pointVector _value (slot-value (slot-value this 'f_shapeTypeFactory) 'f_LINE)))
                    (if (jm_equals_1 (slot-value this 'f_shapeTypeFactory) _key)
                    (progn
                    (jm_addShapes_3 this _pointVector _value (slot-value (slot-value this 'f_shapeTypeFactory) 'f_CIRCLE)))
                    (if (or (eq (slot-value (slot-value this 'f_shapeTypeFactory) 'f_KEY_RECT) _key) (eq (slot-value (slot-value this 'f_shapeTypeFactory) 'f_KEY_RECTANGLE) _key))
                    (progn
                    (jm_addShapes_3 this _pointVector _value (slot-value (slot-value this 'f_shapeTypeFactory) 'f_RECTANGLE)))))))
                    (setf _index (JR.i32 (+ _index 1))))))
            (return-from jreturn (jm_toPoints_1 this _pointVector)))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (JR.throw (JR.newException "IllegalArgumentException" (slot-value this 'f_ERROR_PARSE_SVG_JSON) _e))))))))

    
(unless (fboundp 'jm_addShapes_3) (defgeneric jm_addShapes_3 (this p1 p2 p3)))
(defmethod jm_addShapes_3 ((this SVGAsJSONSimpleLoader) _pointVector _value _shapeType)
  (declare (ignorable this _pointVector _value _shapeType))
  (let (_array _size _index)
  (declare (ignorable _array _size _index))
    (block jreturn
        (if (typep _value 'JSONArray)
            (progn
            (setf _array _value)
            (setf _size (jm_length_0 _array))
            (progn
                (setf _index 0)
                (block jbreak (loop while (< _index _size) do
                    (block jcontinue
                (jm_addShape_3 this _pointVector (jm_opt_1 _array _index) _shapeType))
                    (setf _index (JR.i32 (+ _index 1)))))))
            (progn
            (jm_addShape_3 this _pointVector _value _shapeType))))))

    
(unless (fboundp 'jm_addShape_3) (defgeneric jm_addShape_3 (this p1 p2 p3)))
(defmethod jm_addShape_3 ((this SVGAsJSONSimpleLoader) _pointVector _value _shapeType)
  (declare (ignorable this _pointVector _value _shapeType))
  (let (_shape)
  (declare (ignorable _shape))
    (block jreturn
        (setf _shape (jm_asObject_2 this _value (jm_getName_0 _shapeType)))
        (if (eq _shapeType (slot-value (slot-value this 'f_shapeTypeFactory) 'f_LINE))
            (progn
            (jm_addLine_2 this _pointVector _shape))
            (if (eq _shapeType (slot-value (slot-value this 'f_shapeTypeFactory) 'f_CIRCLE))
            (progn
            (jm_addCircle_2 this _pointVector _shape))
            (progn
            (jm_addRectangle_2 this _pointVector _shape)))))))

    
(unless (fboundp 'jm_addLine_2) (defgeneric jm_addLine_2 (this p1 p2)))
(defmethod jm_addLine_2 ((this SVGAsJSONSimpleLoader) _pointVector _line)
  (declare (ignorable this _pointVector _line))
  (let ()
    (block jreturn
        (jm_addPoint_3 this _pointVector (jm_readInt_2 this _line (slot-value this 'f_KEY_X1)) (jm_readInt_2 this _line (slot-value this 'f_KEY_Y1)))
        (jm_addPoint_3 this _pointVector (jm_readInt_2 this _line (slot-value this 'f_KEY_X2)) (jm_readInt_2 this _line (slot-value this 'f_KEY_Y2)))
        (jm_addSeparator_1 this _pointVector))))

    
(unless (fboundp 'jm_addCircle_2) (defgeneric jm_addCircle_2 (this p1 p2)))
(defmethod jm_addCircle_2 ((this SVGAsJSONSimpleLoader) _pointVector _circle)
  (declare (ignorable this _pointVector _circle))
  (let (_cx _cy _radius _angle _x _y _index)
  (declare (ignorable _cx _cy _radius _angle _x _y _index))
    (block jreturn
        (setf _cx (jm_readInt_2 this _circle (slot-value this 'f_KEY_CX)))
        (setf _cy (jm_readInt_2 this _circle (slot-value this 'f_KEY_CY)))
        (setf _radius (jm_readInt_2 this _circle (slot-value this 'f_KEY_R)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (<= _index (slot-value this 'f_CIRCLE_SEGMENTS)) do
                (block jcontinue
            (setf _angle (JR.idiv (JR.i32 (* (* (Math.jstatic_PI) 2.0d0) _index)) (slot-value this 'f_CIRCLE_SEGMENTS)))
            (setf _x (JR.round (+ (coerce _cx 'double-float) (* (cos _angle) (coerce _radius 'double-float)))))
            (setf _y (JR.round (+ (coerce _cy 'double-float) (* (sin _angle) (coerce _radius 'double-float)))))
            (jm_addPoint_3 this _pointVector _x _y))
                (setf _index (JR.i32 (+ _index 1))))))
        (jm_addSeparator_1 this _pointVector))))

    
(unless (fboundp 'jm_addRectangle_2) (defgeneric jm_addRectangle_2 (this p1 p2)))
(defmethod jm_addRectangle_2 ((this SVGAsJSONSimpleLoader) _pointVector _rectangle)
  (declare (ignorable this _pointVector _rectangle))
  (let (_x _y _width _height)
  (declare (ignorable _x _y _width _height))
    (block jreturn
        (setf _x (jm_readInt_3 this _rectangle (slot-value this 'f_KEY_X) 0))
        (setf _y (jm_readInt_3 this _rectangle (slot-value this 'f_KEY_Y) 0))
        (setf _width (jm_readInt_2 this _rectangle (slot-value (slot-value this 'f_graphicsStrings) 'f_WIDTH)))
        (setf _height (jm_readInt_2 this _rectangle (slot-value (slot-value this 'f_graphicsStrings) 'f_HEIGHT)))
        (jm_addPoint_3 this _pointVector _x _y)
        (jm_addPoint_3 this _pointVector (JR.i32 (+ _x _width)) _y)
        (jm_addPoint_3 this _pointVector (JR.i32 (+ _x _width)) (JR.i32 (+ _y _height)))
        (jm_addPoint_3 this _pointVector _x (JR.i32 (+ _y _height)))
        (jm_addPoint_3 this _pointVector _x _y)
        (jm_addSeparator_1 this _pointVector))))

    
(unless (fboundp 'jm_addPoint_3) (defgeneric jm_addPoint_3 (this p1 p2 p3)))
(defmethod jm_addPoint_3 ((this SVGAsJSONSimpleLoader) _pointVector _x _y)
  (declare (ignorable this _pointVector _x _y))
  (let ()
    (block jreturn
        (jm_add_1 _pointVector (vector _x _y)))))

    
(unless (fboundp 'jm_addSeparator_1) (defgeneric jm_addSeparator_1 (this p1)))
(defmethod jm_addSeparator_1 ((this SVGAsJSONSimpleLoader) _pointVector)
  (declare (ignorable this _pointVector))
  (let ()
    (block jreturn
        (jm_add_1 _pointVector (vector (aref (slot-value this 'f_SHAPE_SEPARATOR) 0) (aref (slot-value this 'f_SHAPE_SEPARATOR) 1))))))

    
(unless (fboundp 'jm_readInt_2) (defgeneric jm_readInt_2 (this p1 p2)))
(defmethod jm_readInt_2 ((this SVGAsJSONSimpleLoader) _anyType _key)
  (declare (ignorable this _anyType _key))
  (let (_value)
  (declare (ignorable _value))
    (block jreturn
        (setf _value (jm_get_1 _anyType _key))
        (if (null _value)
            (progn
            (JR.throw (JR.newException "IllegalArgumentException" (JR.concat (slot-value this 'f_ERROR_MISSING_KEY_PREFIX) _key)))))
        (return-from jreturn (jm_toInt_2 this _value _key)))))

    
(unless (fboundp 'jm_readInt_3) (defgeneric jm_readInt_3 (this p1 p2 p3)))
(defmethod jm_readInt_3 ((this SVGAsJSONSimpleLoader) _anyType _key _defaultValue)
  (declare (ignorable this _anyType _key _defaultValue))
  (let (_value)
  (declare (ignorable _value))
    (block jreturn
        (handler-case (progn
            (if (jm_has_1 _anyType _key)
                (progn
                (setf _value (jm_get_1 _anyType _key))
                (return-from jreturn (jm_toInt_2 this _value _key)))))
            (error (jcaught) (let ((_e (JR.caught jcaught))) (declare (ignorable _e))
            (jm_printStackTrace_0 _e))))
        (return-from jreturn _defaultValue))))

    
(unless (fboundp 'jm_toInt_2) (defgeneric jm_toInt_2 (this p1 p2)))
(defmethod jm_toInt_2 ((this SVGAsJSONSimpleLoader) _value _key)
  (declare (ignorable this _value _key))
  (let ()
    (block jreturn
        (if (numberp _value)
            (progn
            (return-from jreturn (JR.round (jm_doubleValue_0 _value)))))
        (if (stringp _value)
            (progn
            (return-from jreturn (JR.round (Double.jm_parseDouble_1 _value)))))
        (JR.throw (JR.newException "IllegalArgumentException" (JR.concat (slot-value this 'f_ERROR_INVALID_NUMBER_PREFIX) _key))))))

    
(unless (fboundp 'jm_asObject_2) (defgeneric jm_asObject_2 (this p1 p2)))
(defmethod jm_asObject_2 ((this SVGAsJSONSimpleLoader) _value _name)
  (declare (ignorable this _value _name))
  (let ()
    (block jreturn
        (if (typep _value 'JSONObject)
            (progn
            (return-from jreturn _value)))
        (JR.throw (JR.newException "IllegalArgumentException" (JR.concat (slot-value this 'f_ERROR_EXPECTED_OBJECT_PREFIX) _name))))))

    
(unless (fboundp 'jm_toPoints_1) (defgeneric jm_toPoints_1 (this p1)))
(defmethod jm_toPoints_1 ((this SVGAsJSONSimpleLoader) _pointVector)
  (declare (ignorable this _pointVector))
  (let (_points _point _index)
  (declare (ignorable _points _point _index))
    (block jreturn
        (if (= (jm_size_0 _pointVector) 0)
            (progn
            (return-from jreturn (slot-value this 'f_EMPTY_POINTS))))
        (setf _points (JR.newArray 0 (jm_size_0 _pointVector) 2))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index (jm_size_0 _pointVector)) do
                (block jcontinue
            (setf _point (jm_get_1 _pointVector _index))
            (setf (aref _points _index) _point))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn _points))))

    
(defun SVGAsJSONSimpleLoader.jm_main_1 (_args)
  (declare (ignorable _args))
  (let (_svgAsJson _points _stringBuilder _size _size2 _index2 _index)
  (declare (ignorable _svgAsJson _points _stringBuilder _size _size2 _index2 _index))
    (block jreturn
        (setf _svgAsJson (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.concat (JR.unescape "{\\\"svg\\\": {\\n") (JR.unescape "    \\\"rect\\\": {\\n")) (JR.unescape "        \\\"width\\\": 20,\\n")) (JR.unescape "        \\\"fill\\\": \\\"#008c00\\\",\\n")) (JR.unescape "        \\\"height\\\": 20\\n")) (JR.unescape "    },\\n")) (JR.unescape "    \\\"xmlns\\\": \\\"http://www.w3.org/2000/svg\\\",\\n")) (JR.unescape "    \\\"width\\\": 20,\\n")) (JR.unescape "    \\\"height\\\": 20\\n")) (JR.unescape "}}\\n")))
        (setf _points (jm_load_1 (SVGAsJSONSimpleLoader.jm_getInstance_0) _svgAsJson))
        (setf _stringBuilder (StringMaker.jnew_0))
        (setf _size (length _points))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _size2 (length (aref _points _index)))
            (progn
                (setf _index2 0)
                (block jbreak (loop while (< _index2 _size2) do
                    (block jcontinue
                (jm_appendint_1 _stringBuilder (aref (aref _points _index) _index2))
                (jm_append_1 _stringBuilder (slot-value (CommonSeps.jm_getInstance_0) 'f_COMMA)))
                    (setf _index2 (JR.i32 (+ _index2 1)))))))
                (setf _index (JR.i32 (+ _index 1))))))
        (JR.println (jm_toString_0 _stringBuilder)))))


(JR.classPackage "SVGAsJSONSimpleLoader" "org.allbinary.animation")

