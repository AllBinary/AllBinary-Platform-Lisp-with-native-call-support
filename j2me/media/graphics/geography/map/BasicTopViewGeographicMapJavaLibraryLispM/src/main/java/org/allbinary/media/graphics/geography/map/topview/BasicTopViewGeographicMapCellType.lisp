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
;;;; package org.allbinary.media.graphics.geography.map.topview

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BasicTopViewGeographicMapCellType (JObject)
  ((f_logUtil :initform nil)
   (f_name :initform nil)
   (f_cost :initform 0)
   (f_types :initform nil)))

    
(defun BasicTopViewGeographicMapCellType.jm_createType_3 (_name _type _cost)
  (declare (ignorable _name _type _cost))
  (let (_types)
  (declare (ignorable _types))
    (block jreturn
        (setf _types (BasicArrayListS.jnew_1 1))
        (jm_add_1 _types _type)
        (return-from jreturn (BasicTopViewGeographicMapCellType.jnew_3 _name _types _cost)))))

    
(defun BasicTopViewGeographicMapCellType.jnew_3 (_name _types _cost)
  (declare (ignorable _name _types _cost))
  (let ((this (make-instance 'BasicTopViewGeographicMapCellType)))
    (BasicTopViewGeographicMapCellType.jinit_3 this _name _types _cost)
    this))

(defun BasicTopViewGeographicMapCellType.jinit_3 (this _name _types _cost)
  (declare (ignorable this _name _types _cost))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
  (let (_size _typeArray _typeAsInteger _type _index)
  (declare (ignorable _size _typeArray _typeAsInteger _type _index))
    (block jreturn
        (setf _size (jm_size_0 _types))
        (setf _typeArray (JR.tagArray "I" (JR.newArray 0 _size)))
        (setf _typeAsInteger nil)
        (setf _type 0)
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (setf _typeAsInteger (jm_get_1 _types _index))
            (setf _type (jm_intValue_0 _typeAsInteger))
            (if (null (aref (jm_getGeographicMapCellTypeArray_0 (GeographicMapCellTypeFactory.jm_getInstance_0)) _type))
                (progn
                (RaceTrackGeographicMapCellType.jnew_4 _name _type _cost 0))
                (progn
                nil))
            (setf (aref _typeArray _index) _type))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (slot-value this 'f_name) _name)
        (setf (slot-value this 'f_cost) _cost)
        (setf (slot-value this 'f_types) _typeArray)))
  this)

    
(unless (fboundp 'jm_isType_1) (defgeneric jm_isType_1 (this p1)))
(defmethod jm_isType_1 ((this BasicTopViewGeographicMapCellType) _type)
  (declare (ignorable this _type))
  (let ()
    (block jreturn
        (return-from jreturn (jm_hasType_1 this (jm_getType_0 _type))))))

    
(unless (fboundp 'jm_hasType_1) (defgeneric jm_hasType_1 (this p1)))
(defmethod jm_hasType_1 ((this BasicTopViewGeographicMapCellType) _type)
  (declare (ignorable this _type))
  (let (_size _index)
  (declare (ignorable _size _index))
    (block jreturn
        (setf _size (length (slot-value this 'f_types)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (if (= (aref (slot-value this 'f_types) _index) _type)
                (progn
                (return-from jreturn t))))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn nil))))

    
(unless (fboundp 'jm_getTypes_0) (defgeneric jm_getTypes_0 (this)))
(defmethod jm_getTypes_0 ((this BasicTopViewGeographicMapCellType))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_types)))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this BasicTopViewGeographicMapCellType))
  (declare (ignorable this))
  (let (_stringMaker _size _index)
  (declare (ignorable _stringMaker _size _index))
    (block jreturn
        (setf _stringMaker (StringMaker.jnew_0))
        (setf _size (length (slot-value this 'f_types)))
        (progn
            (setf _index 0)
            (block jbreak (loop while (< _index _size) do
                (block jcontinue
            (jm_append_1 (jm_appendint_1 _stringMaker (aref (slot-value this 'f_types) _index)) (slot-value (CommonSeps.jm_getInstance_0) 'f_COMMA)))
                (setf _index (JR.i32 (+ _index 1))))))
        (return-from jreturn (jm_toString_0 _stringMaker)))))


(JR.classPackage "BasicTopViewGeographicMapCellType" "org.allbinary.media.graphics.geography.map.topview")

