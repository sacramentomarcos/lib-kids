import _app from './app'

const port = Number(process.env.PORT || 3000);



_app.listen({ port }, () => {
    console.log(`🚀 Server running on http://localhost:${port}`);
});