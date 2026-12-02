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

(defclass GeographicMapCellPositionFactoryInterface (JObject)
  ())

(defun GeographicMapCellPositionFactoryInterface.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellPositionFactoryInterface)))
    (GeographicMapCellPositionFactoryInterface.jinit_0 this)
    this))

(defun GeographicMapCellPositionFactoryInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getInstance_7) (defgeneric jm_getInstance_7 (this p1 p2 p3 p4 p5 p6 p7)))
(defmethod jm_getInstance_7 ((this GeographicMapCellPositionFactoryInterface) _geographicMapInterface _i_column _i_row _columns _rows _width _height)
  (declare (ignorable this _geographicMapInterface _i_column _i_row _columns _rows _width _height))
  (error (JR.newException "AbstractMethodError" "getInstance")))


(JR.classPackage "GeographicMapCellPositionFactoryInterface" "org.allbinary.media.graphics.geography.map")

