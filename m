Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487198;
	b=n77UG0PwWwLCugEsF0TYq2rYZl3MWMfCz77VvMHeeGUuobACiWygmye6yZGUBuCaoSrM
	 X9Pc51iimwsBXOkdo7r+3iLadYEbdkKJy5FMP0C+IpqCqT71RQ/ZozXmCrlUSrnlYBN87
	 1ijnDgHSD8bdzz+iD+NKA1zBxHwyH5Uow0a8s2vTR6csNAkSITYZ1NB8FNsB5XKzboSNH
	 LsAZVDGi4jMRN4gA2h1VmFO9zbYd+e7BTIhNiZRJeVai+VHZDj0BjC2xjbIRxP+sEcJJY
	 T7ZvKCV6uTLyEMtYxR2g5itQNaJJ54uXkjqyxZU9LFpc04ggy3X4NQ+uanVkj8E5knQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=fYG27EFibwtY26ZEDQMeBXhUI6WR9mqdToW/G46HV/E=;
	b=mu7a71c+bC6W+DJrYnimNtlwauWSkybK9PuBWvLiEPP0IW+wnW1Y/v1uDQC1Nz9GGFa1
	 3NSeXBbb1WCwwEicmPbp1vVJn54y10vAJuh79+QnUWYHekqK//X5CxgSFyYgUjhfD2KJz
	 NraWQVJgQBgPbbtxxD/POUEG3EouT4N2lb84VunlCNVlOI2W3pksQLZ7ma4ezs+xiAYLI
	 8z45ejlOJVwxpidhpJdbJhB3MxdggNxiWtXG02vOA3vkb7RWDi3Salpd0Dr1gVToBOsWP
	 h7hu6x887wp2mUPFgInoRIM6eT8wALz96Q5hDCEyJDkmJ/SxD0gzwvBNt8TezzCc+kg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dO5YAtB2;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C14E606A31F
	for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 19:46:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C14E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dO5YAtB2
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4f152bd44b5so2375672f8f.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 11:46:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798487197; x=1799091997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fYG27EFibwtY26ZEDQMeBXhUI6WR9mqdToW/G46HV/E=;
        b=dO5YAtB2JjXOVbB/eLppI4mXM7mWFY1XNfSRHZU4osJE5ScvoyhKWgaBNgwi2aJPIk
         ecYodyJs1IKoe6Es/fm3lElR4/Y2hshna/JoRsa3ZHOugSpabIMjARF4hOK6I7r1kKTb
         eW0+tJ3pC/U91CozXUDvNDrmQovNwkIrtfo2lcXxg2bwP/Fb5YKhAjC9KjGDV/bH4o1z
         7PR66If+2eFrGdgsh8Do0YBfU5qIsFv98LaxtV0zWVAVqlEsJ1VSflemTLC86kNGE3eE
         pZClaaRL2aLLokf0u9dP15McCt7wb0yBx3rbSZUHNBAgUOjW3bVPYUkIfXmaufja9ZBB
         otPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798487197; x=1799091997;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYG27EFibwtY26ZEDQMeBXhUI6WR9mqdToW/G46HV/E=;
        b=TokSvCTXcqRRKEKBnq+/BIDrUqePmtLeEc8UwEFNXW9ycacxB4lj58uQTXCLZkjz8F
         y4rgnwy64nwaalk7Pei3nsxFLPMtAOEpqU1izyh/BVSelBGOx+5AgeFOcKvQj5QgiVRI
         pPKmLW0jOi60lF1xcYK9zUNPdrsF2hue0viWugFPO6/BZPQfZuQV7okw3uHRMPI0lLAl
         oajcke+VfxnNAmHAyqR9FGErnWXXAO6SH2Bn5OTT0Sz18inFlGMxhzpfaGzNCQJth8K+
         FPWTyvuZAOW+XLBhAkQxVParMXJDj4bXmWQuxqbvATwVMLcdpRhXEIxGcFxp/HoUNJi7
         248A==
X-Forwarded-Encrypted: i=1; AL+hErE1LjjDZvDjp1SSqdxI6XN2FaaujIR5k86oGQKwym+MUZDz9/WoPPcUqlIQfZokEOr+UoTCKac=@vger.kernel.org
X-Gm-Message-State: AB4q+uGr7N5LwS7i05Dw6HCkqvwUJPjmXt+OTW/dnP304VvUcChZ2/tb
	0qoVCladiOrhsy9XOGiz1mkGt5NA96yn0EGOnxceofCIbfDAICSSyCsD
X-Gm-Gg: AZFdTZeR6kn1H4sAXNy71bJlCAQppso8ptMqmVaEyyNxXLmuRjWHBroL+UGR1xugfEA
	g01aeGgzoHO9Z2Ddn8fKn0m65hPCSdvloEo8MSwZ4ltkuqRJwmo9QWBqRwWLuF0P9W5tkp11Zl2
	juMjny9BQdu3CbJpp7flU8/vmXnmc9LSvbU3mslllDXFJCbBvY5Aui9VY4kYSJ8HK+k3DExHHTe
	AySH8adUPbWkbInOwlalu4rAjlBRd7D4IETmk2Le+lLYfoiYXWCV2xD5vFk0eZxJMkyOVqvV0/w
	PS6KanGOcNTbl2e0J4rKE6ZIG/jxZxwy/kkrr8BGNxlZHhBKozq0yWmi7XgqHrHFUSey6iSu+iI
	c7w1PMZKejya5ydNcZCrQTJVLgMywLSG0VCS582MCdAyTjA3/fX0yKAuZbBHrf6tFpsP7y8U9OA
	BZsogScj06eg40zPVEl7FC9TVHonUv7DqSWYc0kw3Qjgd3rdM9klw0z8hp2X3J8gyoe0612af4L
	j2En6YZ3VSLl46qa0l3pDDpJKa6s+I+sk561FL9dt9HMbPw0DdB2QGtx/jcstbTgvlIP5emVxOZ
	cAGCEtB0dtNcWDnZUOFIVWxUshe8XrqOpCja0tc2rHGVL531u1Gm/2FDwWSF
X-Received: by 2002:a05:6000:2912:b0:4f1:393d:500f with SMTP id ffacd0b85a97d-4f1393d517dmr31920790f8f.11.1798487196621;
        Mon, 28 Dec 2026 11:46:36 -0800 (PST)
Received: from [192.168.18.21] ([46.197.184.18])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1426d1134sm36703352f8f.35.2026.12.28.11.46.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 11:46:36 -0800 (PST)
Message-ID: <1c920415-e990-47b7-a471-f11dab2e260b@gmail.com>
Date: Mon, 28 Dec 2026 22:46:33 +0300
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net] rxrpc: Fix bundle leak when a client connection is
 replaced
To: netdev-bot+sinfo@kernel.org
Cc: David Howells <dhowells@redhat.com>,
 Marc Dionne <marc.dionne@auristor.com>, "David S. Miller"
 <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 linux-afs@lists.infradead.org, netdev@vger.kernel.org
References: <20261228193909.382292-1-omermetekaya0@gmail.com>
 <179848708312.3287.5911720718048680699@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?=C3=96mer_Mete_Kaya?= <omermetekaya0@gmail.com>
In-Reply-To: <179848708312.3287.5911720718048680699@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit



On 12/28/26 22:44, netdev-bot+sinfo@kernel.org wrote:
> Hi!
> 
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
> 
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
> 

theoretical

> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
> 
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.

