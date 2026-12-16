Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440340;
	b=dk6RpxFJetdhjDGKKKqihg3EVZv0ioBC9/2SqABdIORCsyKQhwyg/GGYYBDmAt0CUwKD
	 fxc/bWOZbZWV0j0ynBWxVYoTujGpvZrRxWG1YcvlfB2XNc66SropowildH8MXAf+exDlT
	 4d6xmAkydo4S4VXKoN/2vmzbfZS7fRLx53kNDteXxaBNmdeTt8LpRN/EL96DbE+b1ymFf
	 qBynITrA/+QlqBb4laMHsb2qdi38xS4+oqqLoT0bpr/9pay2flmudGpssjNNY0R7PgD1J
	 S/k61tTBKjUGQmM6fqpOGaoGfLhb66r2tIyvLxoi1/W01YWxuc3kTug6XSvs+4hELwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440340;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PBz4X0NKK0q2v8uEkr+SyyN8Bi4xBkclVf8sFn0wfCQ=;
	b=wWLHOxKZb2AdGAdaw8isw7zSOUXA9kjky8x0bqZNYnP7fgReyLXZrnYOU4Kro5ICH04U
	 LZ9XE7lo02+Gdu+vfScZA7HKbnYNWG6FkI2hE/vpFJxNYstXUXIIRTD1smqe2Rc05ZcnP
	 IypNaSX5acsTRUkHr2EAsWVzGphteoQnPb+dVSUaM3Gu2xSAn2UnLoXS8AYl3o9Mb+Q1h
	 d+aPrzQkwQ88AxMkNVuQ/kiBOLqsklWFKWgs7Fl52y3ft/D3FuNt+pUUasZOEyjnUVc2t
	 zRXsqdCW+tfmpdQGbhN8y/R/ZoPznQSB3fygflpsYiTcOmfIog0MpTnXcGy3R9jbCyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Nc3G2xY/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7BE3606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 16:59:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nc3G2xY/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 437151F01562;
	Wed, 16 Dec 2026 16:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440340;
	bh=PBz4X0NKK0q2v8uEkr+SyyN8Bi4xBkclVf8sFn0wfCQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=Nc3G2xY/jWqJTlNm2fn1jUAg8ij7RvcUxZlBghjnS8Q/ECP7e8YEfx9RYwDfBK2lS
	 RPsyo2Bd67At83EzyWEbtmaEZRw99JOPLM6MC5mqUCCvN2DKHPcxktQAinAjflvpsV
	 FAsmgdxd77gp4ze92isOOGxQTu5j1Gd50Q28leDyR1ZmES/iLfs8QdMzmXt6b+15Av
	 rqbZzKz8qRXam7WsJ4yHEApOSR4Xq9M1mcUltS4fQu0uCZms3JcdUsHo2f4mY+qsdy
	 lreesaVC0hHGVI70/ZFjdLtFjzZIoOv+bNu5EqNsIrL7N9drZ6P2KEcW74KZ2fn2vJ
	 tJot///utmJgA==
Date: Wed, 16 Dec 2026 08:58:59 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Wentao Guan <guanwentao@uniontech.com>
Cc: edumazet@google.com, ncardwell@google.com, kuniyu@google.com,
 netdev@vger.kernel.org, melotti@google.com
Subject: Re: [PATCH net-next v2] tcp: cancel cloned request timers without
 waiting
Message-ID: <20261216085859.4249ea73@kernel.org>
In-Reply-To: <72918C6B4A6E0CC7+20261120040954.57832-2-guanwentao@uniontech.com>
References: <72918C6B4A6E0CC7+20261120040954.57832-2-guanwentao@uniontech.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Fri, 20 Nov 2026 12:09:55 +0800 Wentao Guan wrote:
> Subject: [PATCH net-next v2] tcp: cancel cloned request timers without waiting

Looks like this fell thru the cracks but is still relevant.
Applied, thanks!

 1d68037c9a04 ("tcp: cancel cloned request timers without waiting")
