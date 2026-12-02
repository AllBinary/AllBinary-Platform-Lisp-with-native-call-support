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

(defclass GeographicMapCellTypeFactory (JObject)
  ((f_logUtil :initform nil)
   (f_geographicMapCellTypeArray :initform nil)))

(defvar GeographicMapCellTypeFactory.jcell_instance :jnone)
(defun GeographicMapCellTypeFactory.jstatic_instance ()
  (when (eq GeographicMapCellTypeFactory.jcell_instance :jnone) (setf GeographicMapCellTypeFactory.jcell_instance (GeographicMapCellTypeFactory.jnew_0)))
  GeographicMapCellTypeFactory.jcell_instance)
(defun (setf GeographicMapCellTypeFactory.jstatic_instance) (value) (setf GeographicMapCellTypeFactory.jcell_instance value))

(defun GeographicMapCellTypeFactory.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellTypeFactory)))
    (GeographicMapCellTypeFactory.jinit_0 this)
    this))

(defun GeographicMapCellTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_geographicMapCellTypeArray) (JR.newArray nil 512))
  this)

    
(defun GeographicMapCellTypeFactory.jm_getInstance_0 ()
  (let ()
    (block jreturn
        (return-from jreturn (GeographicMapCellTypeFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_get_1) (defgeneric jm_get_1 (this p1)))
(defmethod jm_get_1 ((this GeographicMapCellTypeFactory) _type)
  (declare (ignorable this _type))
  (let ()
    (block jreturn
        (return-from jreturn (aref (slot-value this 'f_geographicMapCellTypeArray) _type)))))

    
(unless (fboundp 'jm_getGeographicMapCellTypeArray_0) (defgeneric jm_getGeographicMapCellTypeArray_0 (this)))
(defmethod jm_getGeographicMapCellTypeArray_0 ((this GeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_geographicMapCellTypeArray)))))

    
(unless (fboundp 'jm_getStartType_0) (defgeneric jm_getStartType_0 (this)))
(defmethod jm_getStartType_0 ((this GeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getEndType_0) (defgeneric jm_getEndType_0 (this)))
(defmethod jm_getEndType_0 ((this GeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getEmptyType_0) (defgeneric jm_getEmptyType_0 (this)))
(defmethod jm_getEmptyType_0 ((this GeographicMapCellTypeFactory))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isPath_1) (defgeneric jm_isPath_1 (this p1)))
(defmethod jm_isPath_1 ((this GeographicMapCellTypeFactory) _cellType)
  (declare (ignorable this _cellType))
  (let ()
    (block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "GeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map")

