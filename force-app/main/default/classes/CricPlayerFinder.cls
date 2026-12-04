public class CricPlayerFinder
{
    public List<FinderResponse> data;

	public class FinderResponse
	{
		public Integer pid;
		public String fullName;
		public String name;
	}

	public static CricPlayerFinder parse(String json) {
		return (CricPlayerFinder) System.JSON.deserialize(json, CricPlayerFinder.class);
	}

}