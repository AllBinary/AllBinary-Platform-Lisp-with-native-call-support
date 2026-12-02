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
;;;; package org.allbinary.media.graphics.geography.pathfinding

(in-package :allbinary)
(eval-when (:compile-toplevel :load-toplevel :execute)
  (setf *readtable* (copy-readtable))
  (setf (readtable-case *readtable*) :invert))

(defclass PathFindingNode (JObject)
  ((f_parent :initform nil)
   (f_geographicMapCellPosition :initform nil)))

    
(defun PathFindingNode.jnew_2 (_parent _geographicMapCellPosition)
  (declare (ignorable _parent _geographicMapCellPosition))
  (let ((this (make-instance 'PathFindingNode)))
    (PathFindingNode.jinit_2 this _parent _geographicMapCellPosition)
    this))

(defun PathFindingNode.jinit_2 (this _parent _geographicMapCellPosition)
  (declare (ignorable this _parent _geographicMapCellPosition))
    (setf (slot-value this 'f_parent) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
    (setf (slot-value this 'f_geographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_parent) _parent)
        (jm_setGeographicMapCellPositionP_1 this _geographicMapCellPosition)
        (if (eq (slot-value this 'f_geographicMapCellPosition) (SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION))
            (progn
            (JR.throw (JR.newException "Exception" "No GeographicMapCellPosition"))))))
  this)

    
(unless (fboundp 'jm_getParentP_0) (defgeneric jm_getParentP_0 (this)))
(defmethod jm_getParentP_0 ((this PathFindingNode))
  (declare (ignorable this))
  (let ()
    (block jreturn
        (return-from jreturn (slot-value this 'f_parent)))))

    
(unless (fboundp 'jm_setGeographicMapCellPositionP_1) (defgeneric jm_setGeographicMapCellPositionP_1 (this p1)))
(defmethod jm_setGeographicMapCellPositionP_1 ((this PathFindingNode) _geographicMapCellPosition)
  (declare (ignorable this _geographicMapCellPosition))
  (let ()
    (block jreturn
        (setf (slot-value this 'f_geographicMapCellPosition) _geographicMapCellPosition))))

    
(unless (fboundp 'jm_toString_0) (defgeneric jm_toString_0 (this)))
(defmethod jm_toString_0 ((this PathFindingNode))
  (declare (ignorable this))
  (let (_stringBuffer _pathFindingNode)
  (declare (ignorable _stringBuffer _pathFindingNode))
    (block jreturn
        (setf _stringBuffer (StringMaker.jnew_0))
        (jm_append_1 _stringBuffer (JR.className this))
        (jm_append_1 _stringBuffer (slot-value (CommonLabels.jm_getInstance_0) 'f_COLON_SEP))
        (jm_append_1 _stringBuffer " Path: ")
        (jm_append_1 _stringBuffer (jm_toString_0 (slot-value this 'f_geographicMapCellPosition)))
        (setf _pathFindingNode (jm_getParentP_0 this))
        (block jbreak (loop while (not (null _pathFindingNode)) do
                (block jcontinue
            (jm_append_1 _stringBuffer (JR.toString (slot-value _pathFindingNode 'f_geographicMapCellPosition)))
            (jm_append_1 _stringBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_SPACE))
            (setf _pathFindingNode (jm_getParentP_0 _pathFindingNode)))))
        (return-from jreturn (jm_toString_0 _stringBuffer)))))


(JR.classPackage "PathFindingNode" "org.allbinary.media.graphics.geography.pathfinding")

