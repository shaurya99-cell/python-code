#Make a dictionary of 3 movies with their release year. Then print all the keys (movie names) from the dictionary


movies = {

    "raftaar" : "2023",
    "dangal" : "2016",
    "tiger zinda hai" : "2017",

}
input = input("Enter a movie name to check its release year: ")
print(movies[input])  # Output: Release year of the movie
#print(movies.keys())