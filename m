Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796462164;
	b=yoTrrLziy4lQUWYU48tdvypo7qT5iUk5JOARZoh2giR7IjFXeYOHNGlJi65DVq2CQjyv
	 /2HKpCay6wbJ80hjQoXNbn4JMNhrPuKsbU7IKfT5Rey57ugnoaaxy6ZHFuDR7wbCFvzFm
	 LP6eSh6NIzbulCXbbqeOzRjzz/NtOv9BsyC/klEKQ7C+dGdFDXGCJnoV5c4jCEsQjiAEm
	 YRPM/B0fYs/k9Vb73j37hU5HgMu4P7thK7xQp1MbRxBe04rW3oxgG8kwVMXIMjm7hLQ/A
	 3Rje3Vfd7l1/WjSvKh/cDEuJ375gqwzWANPc/kIU9g1t98uRV3x+ogXTUzvPa0fXnPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796462164;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KfEbT1RAI5WwnmRNgaysi6+m0+JXEO97oEwfrwuedOo=;
	b=hSO3oynpWw/id2V/Nb+W6UrYbh7Gd0kHuDyiZME3y6FFfGz7ChKZq6xlKt3Qdxzw6Rxs
	 /fMMZlwvnSedffKeCKIVvPRyEKlhMQAFSz1U0ltolLtWDdFFarT28lmhvq6dbd9cC6oy5
	 oB942y7KOcNYqdPbz4GWeQLF8DS20YZocv88SlhAgiK9f1lTqTLkoxfjJNuoQvUGoFxzT
	 Q8CI2VusljxahF/LJTrsdGc0JqnLZYAOnyTL+95OAj/NhPUBcsQkpXZzXCCQtxrcQfnNk
	 eRyX4Pnff4l7VnGJqMhZsdiHiXShF/1uLwHzPYatrz23PHNQtUPhoY+MdnFmzbzdIuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2pIlxG0;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B95D8606A322
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 09:16:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B95D8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t2pIlxG0
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-490c3ae81d3so990693f8f.2
        for <netdev@vger.kernel.org>; Sat, 05 Dec 2026 01:16:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796462162; x=1797066962; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KfEbT1RAI5WwnmRNgaysi6+m0+JXEO97oEwfrwuedOo=;
        b=t2pIlxG0/AoJK9f26T0bZg60UNTD1xJRDgjV54/aqD/PebfzMzoPVaBkCyBymhwF3s
         M5LaBjkwIjrJUUGhPG203Jknp6yRrd8sEInTNGsEb7lG6xxhq1W5CCGvd4yiXH7CrSwc
         K7gvFRO9L60TS7yYWn7XJsASSCCbxa0GgWjac2v8TpWCKR6TAWiuLB1m1TPSkxS86sk3
         NYDQeGMoBewTU92EZSoI+SrZ69eqJNgqGkPu0mifjAL6eQXhBuRgXY0qUEVQPmhKf+/T
         ZpIOvoh1ZZpcwjuCBg9PzzK9nWxGb4XLIuUAGWlAWY4cZwZTND8pW1Y+E8VmdDqd51ls
         6+cw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796462162; x=1797066962;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KfEbT1RAI5WwnmRNgaysi6+m0+JXEO97oEwfrwuedOo=;
        b=JAQim8dc7XvgVT2m296tcokgdLLkMvZ4qjBKbHzgAJk6LinCeuR9wXq0ecgzS+WSRv
         VcbTk7++OtfFTqUKjjubQEHPZoOIBopm3kmLVRcXHJPzPqiNkteFhhOq7JaW9Al5DTMp
         EFt3ntkoJETHRWTOsfx5zktEQLkExddXEHo2+qTOyS+GKWPM7cixu2fLgAyY6A8PwQjt
         DjKEDWv8r+iGVVgL5VFFGMpnvuV6glakLKBBzSDUYdS2+YNko4QiDHBoYrRercw5qDR4
         +S69t0JkHvGzeVmdrX2WaoYBnuIlA+R2QLpVy5wGkUJS6k9Mhlko8Zax5Yi/o3dEIMJe
         zQcA==
X-Forwarded-Encrypted: i=1; AL+hErEYwq+tXltaUKBti9O1plFKXqmaMdAbWDlhlbVJcKMJo1FK1w2ma1aePhVedp2LOpW3SZk+EKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEArkCdrmX5jvypP2cgiFTlt6JQHdwK7Dd3l80Vix6xqtUt85WZ
	XBJGyenwPNaSGYcspKHxrNQNOBX0qXUCVBU4M8hELkq9sbS6Er+3zPif
X-Gm-Gg: AZFdTZclFDV4aMmaPj0oO1M7fx2A0J0fyFECjMXt54Wu11n4DAfnNstbcNhIui6DpvY
	TYrBtrdM7E8SoC2WEFbj1J8cnkp8hFcVWWt7mxKz4UNIzBm1kzw6dm0bkL+th4MOOzO+pqSvLSz
	1mz0v1bv1Y7SZb5XvR/Ay66pfeSsStXoKU/CIX3pH+4kVlc+CMhkc404N3gKOIJyh+et6pGF8+g
	BZ6EypyRDDZPR2TWeozDQ5mMh13GfP8VSMCnw1KR5S2LTA4jNNi7/Ek7rBgUWgz2RLB+N031lUa
	TalVla/W86fu5WkJSQqICaf7o0Tj+I238DIcNdBK5rg1tIdZM7nCKj+2biE4p8vzaHvDfn36bNx
	9t2LRMhEFGH9P2CKwBZoI5PCP5TrXHIH0WLEpiaUWKhnE05HH4A+bp8oZvL+t2Bo7QJSOKGFe9w
	HxB+pGHyFtw0U5DXdrw4RXQO23ZdyHq3CG02+NgCPz9vcYsoRs2SlxwMrufURyshvgPyUlv1MNc
	vCDYkvwmjQ0JrpWSwFAmYafzwV7mMS0ZFdWdq3boHlr68fBWv9IYOABKaA98lvjKlSeJX9JzkeA
	EGpX1NC5hIPg16lDjN7Le5fj+KsvtUyhAArIJ9XnDWa/SPfeZ5VBZBX8O3t8K6c8VPWbjgXbmdB
	kbt5w+N2iKYQhsPVtcXGYGgRv/Mpxodjz3Q==
X-Received: by 2002:a5d:5f51:0:b0:493:c0a:507d with SMTP id ffacd0b85a97d-4d1e23603f7mr8044012f8f.1.1796462161970;
        Sat, 05 Dec 2026 01:16:01 -0800 (PST)
Received: from pc.tail250202.ts.net ([87.110.86.243])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1724ace7csm9349174f8f.14.2026.12.05.01.16.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 01:16:01 -0800 (PST)
Date: Sat, 5 Dec 2026 11:15:59 +0200
From: Janis Edvarts Lacis <janislacis06@gmail.com>
To: Nguyen Ngoc Thang <ngocthang2710.1999@gmail.com>
Cc: Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	Jason Wang <jasowangio@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	"Jason A . Donenfeld" <Jason@zx2c4.com>, netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	syzbot+fc3b1b923a16043b9d3c@syzkaller.appspotmail.com
Subject: Re: [PATCH net] tap: don't take consumer_lock in tap_sock_destruct()
Message-ID: <r6b2urozmoy4m4ika56lz75xd6poyxjzrq77ss3nkwe2dgf2ho@cvgxfqgmjjam>
References: <20261129155930.234768-1-ngocthang2710.1999@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261129155930.234768-1-ngocthang2710.1999@gmail.com>

Seems like this has already been addressed by commit b0d3ff0f5a22.

Best regards,
Janis
