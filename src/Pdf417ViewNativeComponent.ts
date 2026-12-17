import type { ViewProps } from 'react-native';
import codegenNativeComponent from 'react-native/Libraries/Utilities/codegenNativeComponent';

export interface Pdf417ViewProps extends ViewProps {
  text: string;
  rows?: Int32;
  errorCorrectionLevel?: Int32;
}

export default codegenNativeComponent<Pdf417ViewProps>('Pdf417View');
