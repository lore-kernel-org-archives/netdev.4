Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.166.143.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240908;
	b=Fg1FludnRR+WhQSjXTqzjUw7g83+eAsELGtpCQj5HfKKCp/Y1bLKTkPkMMHhxgtHlL5f
	 vL6ZGd/UHCxkKefYUQf+wfCLizeMJAitlnCUSam1EZVe3xmNzwYRWiUhBfnbAD4hyzVt9
	 qg/gymZwNjU9Fx0wvcMWRpRQjKZNSmRI3ZzuHK6ypvo5kR3s8dCTxZYsdwagn9xL5YEEG
	 oT1aYhoH5WbQeIDt9ycn43eUchl3S+m5k62pnfewy9hLiOlTkONzSpPZaCF6uVigNzVrm
	 hnpqw4AtKHkaLQvlugeTWRiKygX9q10Z3VNxcWcNg+3SxvFCBgR/DlMv1UgAuI95ZHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Message-Id:Date:Subject:Cc:To:
	 From:Feedback-ID:X-Infomaniak-Routing;
	bh=MbdXfJAFEYiRc5OoRmJS0SIIYfsbvd/9zwk2NdsKcRQ=;
	b=eJNIF3OJykpQnLZC0URkHXo6aOk6dwvxNCT+NbwsIqAiGOHEKGccsEbur5p1oNbr1PeO
	 cQqg8VZSIyRZWEsSOvP7mGshoplDALRCMOSZaqTMZ+I8UAPnRUForCt7PNVnC7xO4fY8B
	 RYioLQG7MnFhvdHlwkmDqVOKpXCkh3u+7/NHKvnbhzbMco4iGrJp7xM80CCz3OryubrXS
	 u7x0P82nsBDsO0L9kHw8aMlHywjwDlGXtsMxqwzK+UH7OUBHhq/emyYAVeFxNp91YbJT+
	 ETygvYIkcjvsBS9KbGelTIe7JNNBHrsOzTmteDM1c7+x8cJ35DWuUdc0zggdYFVwfHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ik.me;
	spf=pass smtp.mailfrom=ik.me;
	dkim=pass header.d=ik.me header.i=@ik.me header.a=rsa-sha256 header.s=20200325 header.b=L0Dy1pOh;
	arc=none smtp.remote-ip=83.166.143.175
Received: from smtp-8faf.mail.infomaniak.ch (smtp-8faf.mail.infomaniak.ch [83.166.143.175])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666DA606A31D
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 09:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 666DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=ik.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ik.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=ik.me header.i=@ik.me header.a=rsa-sha256 header.s=20200325 header.b=L0Dy1pOh
Received: from smtp-4-0000.mail.infomaniak.ch (smtp-4-0000.mail.infomaniak.ch [10.7.10.107])
	by smtp-4-3000.mail.infomaniak.ch (Postfix) with ESMTPS id 4jnw4y19wrzrNN;
	Mon, 14 Dec 2026 10:34:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ik.me; s=20200325;
	t=1797240898; bh=MbdXfJAFEYiRc5OoRmJS0SIIYfsbvd/9zwk2NdsKcRQ=;
	h=Date:Subject:Cc:To:From:From;
	b=L0Dy1pOhuOEfdfOILL+/NcffNDHNW+3W3JHaalAZW5G4uV4iC2yWfBHdbanyBIJg6
	 nhJtMfr6TzH0l5cYEepAbsBUd1ii6WplcY94fzi1IQUOeK5zfSJ4AdLH5yeUCfMeJ5
	 NUFbDpz+dbjb4Y6uBZikf5jiBtU8h4so9kg6LNdk=
Received: from unknown by smtp-4-0000.mail.infomaniak.ch (Postfix) with ESMTPA id 4jnw4w4qZjzT5y;
	Mon, 14 Dec 2026 10:34:56 +0100 (CET)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=utf-8
Message-Id: <<1797240895402460774.63e37816fd13@ik.me>>
Date: Mon, 14 Dec 2026 09:34:55 +0000
Subject: Loose rp_filter drops packets on unnumbered interfaces
Cc: <netdev@vger.kernel.org>
To: <idosch@nvidia.com>, <dsahern@kernel.org>
From: "nedifinita" <nedifinita@ik.me>
Feedback-ID: :e077848466b5350:ham:4d8dbc5634e1396
X-Infomaniak-Routing: alpha

Hi,

I have a question about the loose rp_filter behavior:

While debugging routing recently, I noticed that loose rp_filter
(rp_filter=3D2) drops packets arriving on an interface without an IPv4
address, even when the source is reachable via another interface.

This does not match the documented loose mode behaviour, which only
fails when the source is not reachable via any interface. In
__fib_validate_source(), the no_addr check jumps to last_resort
before the rpf =3D=3D 1 check, so loose mode behaves like strict mode
here.

Is this intended? Perhaps I'm missing something obvious here though.

Any insights would be appreciated!

nedifinita
