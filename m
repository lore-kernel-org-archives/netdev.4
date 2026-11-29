Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795987425;
	b=15pmnuEwavxpXS/difHY2XE0wBOtI/z3SSA2cw9Hq0oBWhni7DnZGEKvXDyZH1kSVTrN
	 MCx2InKjttitLNqVNr7QfqHmwx5C7MJIDhKsrSchXKvxNHE5gyI2G7owQPsZCiTzQhr7h
	 ZrSb/ieSqxZd594v4Z4CTsaB5Ke4fUo+4zyauz9bE68S8nb+PKQA/uiY96ijCpW72gnQy
	 kxzxWWxgixKsgRA+F8ZedjdcrpQZtIrkZBGWkqKEvKTTs41mdcost/tWxclpKabqGAlAp
	 2OB5hlLfSU/ykNurr62w+bbA6cCDj3owjnqTk4mORldCM+5UJ0dsB0RpZuF7DnjSAWQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795987425;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=1+QqZh8NY0iGV0IVIBX0m5hVlavH0qU98b1amGiroZE=;
	b=CNhRTRZkrhRLLSEgp5sLYmEtJ0FW32bet2ccy1pnviINJdh4raOVHZWXR4elNSY+wgjD
	 ePE4Bt1W1rYkl+Ml3fVO09XEb7eN2zONS+VP+mBLt3ppnZagV/oIEBsdyJl//JcB92h6I
	 oD9nC9yww1nPD1hghvLLV0k+pcLkOYokaaiVWDj3foPMp3DJ59sPHlhcLCX627G6/CqS2
	 +SMAsrDEF4K5nwargK4quUW7L3N9wKNMctZqLu9sxaz43SGQd+fZmVC3idBWDJ1F5Zfrr
	 9NOJeGApqW37eqmBwHhzjDT5yJ0YRXGdBGKnKakb6fvaOYSiTv4inW9nudkuPYsKLZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="rHagKk/R";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCC78606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 21:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCC78606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rHagKk/R
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b4e2fcc300so84184577b3.2
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 13:23:44 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795987424; cv=none;
        d=google.com; s=arc-20260327;
        b=cpapeybQRh11Wqx7Gj2sRggBWQT88WIA9k2TL8c/I2CPBaUZqQg+a/ru+/07t/v0eE
         2VAs7unnISKfAxCWJbqsUGGD/opHFfeNPseyEcjzE4xjUC2WBWLB6l13nuTwm7EX9hIe
         EU3T8umdXb+GLThX+KNp1+GloFmUnC2nTv7n+5EtiybLwMahx+5W4WbTpZAv1ak8Ut76
         LGXNA0qhPNdOZ+ZIqodpOC+sWGYWmSHTxH1cYBcXopxmANFRYJT+S9YkmZ8QJJmf00qS
         MR8TdIV/clmOIGZ+vOA7AdKr1Rrd7yq+nKDcoJc3XFVFLSJo0BuANNgvbvalmwsWhnWo
         2Rsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1+QqZh8NY0iGV0IVIBX0m5hVlavH0qU98b1amGiroZE=;
        fh=IRzOK2V73CKhxhciul48MKpV998DG0IafjIIKsoHX+4=;
        b=BCveUHnSJHmbimmvByhbQa7sZIjU4Y3IfkmOoUL2bD/VqhJwzjeiDssxxeaPQuyeLU
         v0Rd6mawfgY8a0DLLefnTApMLOlETK14D9FsBdBXoHrMHkqSr9Vcrg0mTv/Z6OURw+9y
         zF+mnfWVPx7/g4HoU0X/NuSllsWHkmHD3+sYlUwn+Tdi2AEUBaYTPnMYMd+CCXYjSxSJ
         9phvCnU+r6WLoOmDScZ+w2PLuYuC16fble/W037kMseOrQJChfZkI27IoVFzA5fB569o
         Fs1U+rmW0Ui9itRJadBxE713mGvH8Pf61chiQ8VUiJ/X8Xc8OtFCY7cWZjrBwAfSHy/f
         /EwA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795987424; x=1796592224; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1+QqZh8NY0iGV0IVIBX0m5hVlavH0qU98b1amGiroZE=;
        b=rHagKk/R/S3jF3fgWoTc/kxYLN4K9LG8eFWtQ4SS4tf7fs8BAsgKjU0tCjH3pArj3N
         vNV42Dv2Bb/E0kfByY648ShqOPjXAc4z7pIGldXEHP/T9tQ4CKt4BXcIFZSn4DstYqGK
         ou6BFO8R9sWZVqET8FH1AZY6IMShKsa2FsN1FbDCat8CwblmE/S47cOrHJ4go0Gddwb4
         u8xvLQnhuv44FL+qAUoeE7jd+uTMQu1htoO7DjC+JDG00Nr1JRwjxNIo5D7+84oRgZQo
         SqKhF2+PsbngZFS+M/QvfNut48cBQRfkvVRp4IBpAflD2eIHTLcWeD3wAgjw2XD0qsqb
         eBrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795987424; x=1796592224;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1+QqZh8NY0iGV0IVIBX0m5hVlavH0qU98b1amGiroZE=;
        b=obOHixccothEWqbbVEjgAF9PqmcMGdVzYH2kzjhnzhD5g1EeWKfHYAY/MLi6/5Q3wA
         qmC8j6YqKfxlhwEEQ1gwtwLzLySwWHMzMn8lDkiRZ4VqvE2I2w4YxOwKRg4BO9KRHN17
         o6BEhvtvNsCGdCXkFLOuo1i/7SiacOA5YFcZ4zfhiePtNwZQ6oWsKTYZGleTlhPuQWQ/
         6AJqB9V4qXotD+N5Z4j/NYCRDHfh3Z+4wweYqLrJC5cvbLtxYYYrG5Eh2sIG5Jlq0beo
         09uFErm819LxMUAf/WKJYc9ZOgJjaffOhcP8sjnRYB/sY0+qzyNFJpxL4y2bEJSszRXO
         u0cA==
X-Gm-Message-State: APuU4Z/U7TasKGjA/04t42FdQppr5Nv88Rtv6nkfqDwcHfufw3v4Hu0O
	ehxaIBkXAyZKyP2V2f9KlMFSGRpEJ2/dHrcaQWwofTgMEqc92DhrrYyY0e7p+IyzIyrpfMQBl8Q
	ecCCW5dSD1f7XAXaSqR/EinGobLocxZNmeXurPCup
X-Gm-Gg: AZFdTZfQ5l2Bychc6AMukXQkGGfT/A3hTZChVbxwsRVvUaUZMXpzjhbhNUc21bWy84A
	A4C8qa1vCB3tKomL1Qto5VXSJ4r6jxBnwGiLZP+8iOnqAMxjefKfvN6M/5d9/eWdEKcx8exbZO3
	2Yalo09cAJ0kM0iLzgdsJKu0PrxfrMSAETE6e9PUhVI2DMTJzPS1T0hq0itJofm7SLUJyhBi/gL
	rR6khxymx9n2fHP0kHoOYvJJ60sy3QfHsAeH4iajIW+HIcegEp+F4x5RNzRhpULDSNK6oiPeMFJ
	G+DBLZlFYvAoGNOO6MCTRRWovGlhLAHrT+J+wj3fJ4Pr6AztHAtDY0raF9ulImltxRLA6xGKSup
	jrc3rRuHhA+39ptFree4MA0FUsJ/mC8e5q/cU6Gq/t1wSMNVkgtG/ehhfrAB9yQ6YT2LKj40Aku
	n49gJP546Dxa7C9RgQhU2hli9ZzXh7nNNW9w2kaxVRBb5Ffk6vhwgvt61uqnPTeyKlmqA4u1paD
	XDRLbwLRJ7Q7CReFypuohQ/r3oPrA9HOuvoDccMDcmmOkzlfJJ82NWD1aVNxkqQpFaAL2wnbErT
	8kxQOdSBXxnDcjK/uXpw1MQ04wSVLE1DnYSPjrwvhhk8YDuglrZpvWRdidH3/4MfBwYZKNoI1PT
	2X5+GpxN0DpfG+FNAuwuI/j8/5XfE0ijAHcIwnQHWUAkS94EjYDpx
X-Received: by 2002:a05:690c:6509:b0:8b4:d91e:cb44 with SMTP id
 00721157ae682-8b5205182e6mr115641597b3.99.1795987423780; Sun, 29 Nov 2026
 13:23:43 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <cover.1795884313.git.julius@bairaktaris.de> <awuOY-_d7MECkOTk@devvm16445.scu0.facebook.com>
 <20261129112925.1451886-1-julius@bairaktaris.de> <awxt7Y-N-qnXUfIS@devvm16445.scu0.facebook.com>
In-Reply-To: <awxt7Y-N-qnXUfIS@devvm16445.scu0.facebook.com>
From: Julius Bairaktaris <julius@bairaktaris.de>
Date: Sun, 29 Nov 2026 21:23:07 +0000
X-Gm-Features: Aa3M54pSHr28o9vz5_RoQKFF6Y8l0iALh-3sUayE3H2SiudTWbBTfb9wkxXVZo4
Message-ID: <CAC1t37+k09jb2mMvKcLvDhpB5AmUEJO7TYUuGOASdN-iyH=wZQ@mail.gmail.com>
Subject: Re: [PATCH net 0/3] net: gso: segment length of encapsulated GSO packets
To: Stanislav Fomichev <sdf.kernel@gmail.com>
Cc: netdev@vger.kernel.org, davem@davemloft.net, edumazet@kernel.org, 
	kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, willemb@google.com, 
	willemdebruijn.kernel@gmail.com, ncardwell@google.com, kuniyu@google.com, 
	alice.kernel@fastmail.im, wang.zhan@smartx.com, marcelo.leitner@gmail.com, 
	lucien.xin@gmail.com, linux-sctp@vger.kernel.org, dsahern@kernel.org, 
	steffen.klassert@secunet.com, nbd@nbd.name
Content-Type: text/plain; charset="UTF-8"

No Problem! Thanks for all the reviews!
