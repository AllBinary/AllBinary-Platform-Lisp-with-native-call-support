;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2006 AllBinary 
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
;;;; package org.allbinary.game.layer.geological.resources

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass GeologicalGeographicMapCellPositionFactoryInitVisitor (JObject)
  ())

(defun GeologicalGeographicMapCellPositionFactoryInitVisitor.jnew_0 ()
  (let ((this (make-instance 'GeologicalGeographicMapCellPositionFactoryInitVisitor)))
    (GeologicalGeographicMapCellPositionFactoryInitVisitor.jinit_0 this)
    this))

(defun GeologicalGeographicMapCellPositionFactoryInitVisitor.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_visit_2) (defgeneric jm_visit_2 (this p1 p2)))
(defmethod jm_visit_2 ((this GeologicalGeographicMapCellPositionFactoryInitVisitor) _tiledLayer _cellPosition)
  (declare (ignorable this _tiledLayer _cellPosition))
  (let (_geologicalGeographicMapCellPosition)
  (declare (ignorable _geologicalGeographicMapCellPosition))
    (block jreturn
        (setf _geologicalGeographicMapCellPosition _cellPosition)
        (jm_init_0 (jm_getGeologicalResource_0 _geologicalGeographicMapCellPosition)))))
(JR.inheritStatics "GeologicalGeographicMapCellPositionFactoryInitVisitor" "GeographicMapCellPositionFactoryInitVisitorInterface")


(JR.classPackage "GeologicalGeographicMapCellPositionFactoryInitVisitor" "org.allbinary.game.layer.geological.resources")

