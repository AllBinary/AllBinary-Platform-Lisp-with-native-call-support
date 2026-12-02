;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2022 AllBinary 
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

(defclass NoGeographicMapCellPositionFactoryInitVisitor (JObject)
  ())

(defun NoGeographicMapCellPositionFactoryInitVisitor.jnew_0 ()
  (let ((this (make-instance 'NoGeographicMapCellPositionFactoryInitVisitor)))
    (NoGeographicMapCellPositionFactoryInitVisitor.jinit_0 this)
    this))

(defun NoGeographicMapCellPositionFactoryInitVisitor.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_visit_2) (defgeneric jm_visit_2 (this p1 p2)))
(defmethod jm_visit_2 ((this NoGeographicMapCellPositionFactoryInitVisitor) _tiledLayer _cellPosition)
  (declare (ignorable this _tiledLayer _cellPosition))
  (let ()
    (block jreturn nil)))
(JR.inheritStatics "NoGeographicMapCellPositionFactoryInitVisitor" "GeographicMapCellPositionFactoryInitVisitorInterface")


(JR.classPackage "NoGeographicMapCellPositionFactoryInitVisitor" "org.allbinary.media.graphics.geography.map")

