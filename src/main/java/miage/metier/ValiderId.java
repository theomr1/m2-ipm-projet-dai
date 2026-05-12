package miage.metier;

import javax.persistence.Column;
import javax.persistence.Embeddable;


/**
 * Clé composite ValideId.
 */
@Embeddable
public class ValiderId implements java.io.Serializable
{
	/**
	 * Propriétés.
	 */
	@Column(name = "CodeDde")
	private int codeDde;

	@Column(name = "CodeServ")
	private int codeServ;


	/**
	 * Constructeurs.
	 */
	public ValiderId () {}

	public ValiderId (int codeDde, int codeServ)
		{
		this.codeDde = codeDde;
		this.codeServ = codeServ;
		}


	/**
	 * Setter / Getter.
	 */
	public int getCodeDde () { return this.codeDde; }
	public void setCodeDde (int codeDde) { this.codeDde = codeDde; }
	public int getCodeServ () { return this.codeServ; }
	public void setCodeServ (int codeServ) { this.codeServ = codeServ; }


	/**
	 * Redéfinition.
	 */
	@Override
	public String toString ()
		{
		return "ValiderId{" + "codeDde=" + codeDde + ", codeServ=" + codeServ + '}';
		}

	@Override
	public int hashCode ()
		{
		int result = 17;
		result = 37 * result + this.getCodeDde();
		result = 37 * result + this.getCodeServ();
		return result;
		}

	@Override
	public boolean equals (Object obj)
		{
		if (!(obj instanceof ValiderId)) return false;
		ValiderId id = (ValiderId) obj;
		return id.codeDde == this.codeDde && id.codeServ == this.codeServ;
		}

} /*----- Fin de la classe ValideId -----*/
