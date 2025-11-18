package animalsxslt;

import javax.xml.transform.Source;
import javax.xml.transform.Result;
import javax.xml.transform.Transformer;
import javax.xml.transform.TransformerFactory;
import javax.xml.transform.stream.StreamSource;
import javax.xml.transform.stream.StreamResult;
import java.io.File;

public class AnimalsToXml {

    public static void main(String[] args) {
        try {
            Source xmlInput = new StreamSource(new File("input.xml"));

            Source xslt = new StreamSource(new File("transform-xml.xsl"));

            Result xmlOutput = new StreamResult(new File("output.xml"));

            TransformerFactory factory = TransformerFactory.newInstance();
            Transformer transformer = factory.newTransformer(xslt);

            transformer.transform(xmlInput, xmlOutput);

            System.out.println("Готово! Создан файл output.xml");
        } catch (Exception e) {
            System.out.println("Ошибка при преобразовании XML -> XML:");
            e.printStackTrace();
        }
    }
}
