;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2025 AllBinary 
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

(defclass CurrentGeographicMapCellPositionInterface (JObject)
  ())

(defun CurrentGeographicMapCellPositionInterface.jnew_0 ()
  (let ((this (make-instance 'CurrentGeographicMapCellPositionInterface)))
    (CurrentGeographicMapCellPositionInterface.jinit_0 this)
    this))

(defun CurrentGeographicMapCellPositionInterface.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_getCurrentGeographicMapCellPosition_0) (defgeneric jm_getCurrentGeographicMapCellPosition_0 (this)))
(defmethod jm_getCurrentGeographicMapCellPosition_0 ((this CurrentGeographicMapCellPositionInterface))
  (declare (ignorable this))
  (error (JR.newException "AbstractMethodError" "getCurrentGeographicMapCellPosition")))


(JR.classPackage "CurrentGeographicMapCellPositionInterface" "org.allbinary.media.graphics.geography.map")

