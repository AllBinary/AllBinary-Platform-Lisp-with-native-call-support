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
;;;; package org.allbinary.media.graphics.geography.map.platform

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass BasicPlatormGeographicMapCellType (JObject)
  ((f_types :initform nil)))

    
(defun BasicPlatormGeographicMapCellType.jm_createType_1 (_type)
  (declare (ignorable _type))
  (let (_types _basicPlatormGeographicMapCellType)
  (declare (ignorable _types _basicPlatormGeographicMapCellType))
    (block jreturn
        (setf _types (BasicArrayListS.jnew_1 1))
        (jm_add_1 _types (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) _type))
        (setf _basicPlatormGeographicMapCellType (BasicPlatormGeographicMapCellType.jnew_1 _types))
        (return-from jreturn _basicPlatormGeographicMapCellType))))

    
(defun BasicPlatormGeographicMapCellType.jnew_1 (_types)
  (declare (ignorable _types))
  (let ((this (make-instance 'BasicPlatormGeographicMapCellType)))
    (BasicPlatormGeographicMapCellType.jinit_1 this _types)
    this))

(defun BasicPlatormGeographicMapCellType.jinit_1 (this _types)
  (declare (ignorable this _types))
    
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
            (GeographicMapCellType.jnew_2 _type 0)
            (setf (aref _typeArray _index) _type))
                (setf _index (JR.i32 (+ _index 1))))))
        (setf (slot-value this 'f_types) _typeArray)))
  this)

    
(unless (fboundp 'jm_isType_1) (defgeneric jm_isType_1 (this p1)))
(defmethod jm_isType_1 ((this BasicPlatormGeographicMapCellType) _type)
  (declare (ignorable this _type))
  (let ()
    (block jreturn
        (return-from jreturn (jm_hasType_1 this (jm_getType_0 _type))))))

    
(unless (fboundp 'jm_hasType_1) (defgeneric jm_hasType_1 (this p1)))
(defmethod jm_hasType_1 ((this BasicPlatormGeographicMapCellType) _type)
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


(JR.classPackage "BasicPlatormGeographicMapCellType" "org.allbinary.media.graphics.geography.map.platform")

