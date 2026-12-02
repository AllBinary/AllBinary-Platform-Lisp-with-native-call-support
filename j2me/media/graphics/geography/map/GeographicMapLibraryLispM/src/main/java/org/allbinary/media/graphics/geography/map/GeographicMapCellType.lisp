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
;;;; package org.allbinary.media.graphics.geography.map

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeographicMapCellType (JObject)
  ((f_logUtil :initform nil)
   (f_type :initform 0)))

(defvar GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY :jnone)
(defun GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY ()
  (when (eq GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY :jnone) (setf GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY (JR.newArray nil 0)))
  GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)
(defun (setf GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY) (value) (setf GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY value))

(defvar GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE :jnone)
(defun GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE ()
  (when (eq GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE :jnone) (setf GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE (GeographicMapCellType.jnew_2 (Integer.jstatic_MIN_VALUE) 0)))
  GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE)
(defun (setf GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE) (value) (setf GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE value))

    
(defun GeographicMapCellType.jnew_2 (_type _reset)
  (declare (ignorable _type _reset))
  (let ((this (make-instance 'GeographicMapCellType)))
    (GeographicMapCellType.jinit_2 this _type _reset)
    this))

(defun GeographicMapCellType.jinit_2 (this _type _reset)
  (declare (ignorable this _type _reset))
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (_geographicMapCellTypeFactory _geographicMapCellTypeArray)
  (declare (ignorable _geographicMapCellTypeFactory _geographicMapCellTypeArray))
    (block jreturn
        (setf (slot-value this 'f_type) _type)
        (if (/= _type (Integer.jstatic_MIN_VALUE))
            (progn
            (setf _geographicMapCellTypeFactory (GeographicMapCellTypeFactory.jm_getInstance_0))
            (setf _geographicMapCellTypeArray (jm_getGeographicMapCellTypeArray_0 _geographicMapCellTypeFactory))
            (if (or (null (aref _geographicMapCellTypeArray _type)) (= _reset 1))
                (progn
                (setf (aref _geographicMapCellTypeArray _type) this))
                (progn
                (if (/= _reset (JR.i32 (- 1)))
                    (progn
                    (JR.throw (JR.newException "RuntimeException"))))))))))
  this)

    
(unless (fboundp 'jm_getType_0) (defgeneric jm_getType_0 (this)))
(defmethod jm_getType_0 ((this GeographicMapCellType))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_type)))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this GeographicMapCellType))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (JR.toString (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) (slot-value this 'f_type)))))))


(JR.classPackage "GeographicMapCellType" "org.allbinary.media.graphics.geography.map")

