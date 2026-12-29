Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798506130;
	b=SS9KV1HO4kEEBAnWfBl1ZxzRALrjHnXPTb2zZgv6wr1Q6aqetgeS7SAds7O0YVNhBTj2
	 TK4Ywi2t85K665JwDGIALGTuYkuPkMuc1puBvO0oxdeHICio14MVqp1M5Nbbv2t6CMvWK
	 G0bHULzrhiMPfMqtLx515MylvpFEiE65XEMiyVjGFZ77MZX7i80seeVCeDiIcwlE/cCU4
	 bZGJFXX98D6/Q3QgyYfa/N1rjuKdHvpFUd84WHyVpteuw8Ow9Tc2HWQI1JyCkk05h0d8k
	 ATCWzNj0NHHzprbbIMj6Zm+BZcREb31wKPmWfN93XtgpMjctTmJLhRlkJP+DekIFelg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798506130;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=enPJIOHF32JhCtQPVQr5Y7OhlIolZc4ul57lLAi47qI=;
	b=UBv4rP32wV9T7Q9IksRKvmT5xNtLGfW4h0lill5YviO4a/a54XJETjapQVXB4GaSFBaa
	 WeC4i1xAhbfjwUP1DSw1Io8RhawlUE37leGFGa38gp+NrOZcWPfT/BUm7lJDv0NhIP1CG
	 O5QRdGXBKj45CWlexkUSNPOEvLt10V5rFxuSdcPON9AxfgoKqPvLK/2VGqqlz3IYwImfi
	 NFLLg7xSOzlOFaW/8NzawwsV0XtjmH+3iqSbjJy7DCfuMHq51+az2WtBkx7+Lq5nSC72U
	 gAuZxdbLO2WOF6e0Ge/H7XFTo0aQ4NMMaTvvU2vZQJ5uWrQWloS6gktx7BzTNMENKBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDa+pI20;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18A2F606A6AB
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 01:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PDa+pI20
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88B3C1F000DE;
	Tue, 29 Dec 2026 01:02:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798506130;
	bh=enPJIOHF32JhCtQPVQr5Y7OhlIolZc4ul57lLAi47qI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=PDa+pI201kJW0QVC6+qCvpuK9N1iBhZUSWNkbx4VcHeXjcTUQCvr9KMDjxfVclR9q
	 pdVDPe5Err/7dCsSsTjpq1SUPwjezq3aV34jdJ+rkq8xXivSz6NFZFM5m3qyZvxKT0
	 63CR6P8Yhseg/5H5vol365iwcEZaiFxsdPUZKa6iKHCAAIO1dfjnTmKY6sETRzekzk
	 IkHh/clElat8Hkonx5/H1jX9PtBHsgZug7E/LIYhdAFFTeNyJlbOVXf2Va0Fa0tOKl
	 07xPKuskDXqt7TUBOyfFgZm2A24VGeTv3Oz/JKJv06qexIs3yyyjj+Y9szoG35sdFA
	 t6eVvzWFq0Dyw==
Date: Mon, 28 Dec 2026 17:02:09 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Runyu Xiao <runyu.xiao@seu.edu.cn>
Cc: Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S . Miller" <davem@davemloft.net>, Eric Dumazet
 <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Kery Qi
 <qikeyu2017@gmail.com>, Simon Horman <horms@kernel.org>, Scott Feldman
 <sfeldma@gmail.com>, Ido Schimmel <idosch@mellanox.com>,
 netdev@vger.kernel.org, Jianhao Xu <jianhao.xu@seu.edu.cn>, Ziwen Wang
 <ziwenwang@seu.edu.cn>
Subject: Re: [PATCH net] rocker: Annotate concurrent accesses to FDB ageing
 intervals
Message-ID: <20261228170209.750ab185@kernel.org>
In-Reply-To: <20261217152713.2521186-1-runyu.xiao@seu.edu.cn>
References: <20261217152713.2521186-1-runyu.xiao@seu.edu.cn>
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

On Fri, 18 Dec 2026 00:27:13 +0900 Runyu Xiao wrote:
> ofdpa_fdb_cleanup() reads the switch and port ageing intervals to
> schedule the next cleanup and check when learned entries expire.
> Bridge configuration can update these intervals while the timer
> callback is running.

Same story as on your 2-patch series.
You're probably better off making these a series.
-- 
pw-bot: cr
