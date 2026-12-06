Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590851;
	b=cBbA3zeQ910vMRtECz5Q72elJsCxYU+2SGoCMFSyQEmZMlkvxF/a5vGw19gkET5ACp7v
	 sej9e4DpJKWxV6OUeQIDgM+pm9QasJsVY+923egihwomZ589rS/zQ1l2Q5f9AxewRs0WJ
	 msf1b4vhlgn97zjqtujqY9yAsH8B/GBheTIMqNqrMgwsv+Wvnc7FYdndPclr9fw0mEnGZ
	 Hz5OaxmnWGyGwbE8+If5M6HQ+ArPWm7zGsISGGr4zxRQj7ql1waRZBF7szfoNHkeJg8jn
	 w8wXem8+DWc3q49FppnmnyhcfaE7VRm4E6oSqfPtZ+i02pELKOkG4cSWnjNmDpVc74w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C9ER5jJPukUBcLbnhXd2EKOnMMMmhMm/pasZ6KvxN6U=;
	b=E73PevRW9a9822YpjVbZp5t/B54sMxtsKorw2Q8+sld6hceOULQ0J3cGjC1bZP97RnOF
	 7Tv8Kbx8cTQuhbwdYdiC4a9GGM+mM4RshnAgNEcSLPJPPghnte7Vf1U/K5bZZQ732nbGD
	 k1d2c2nBL7Vklsz7mS4aOLig/Owj2CqdsWRSYdeYGnIC41ZBSE1pymZF1H+Ljg/AWWXYL
	 qV0toT+J/PWdq5lt5tnHVF3NqeflMwPcq/r+ieh1O+KCGuJYR+AwYgYOwImQyE4K0o507
	 a5IvBsBhTXrlmHBkPYji/qRSNGZo6+UFZI0KEahOdzvjIFoJKkFUiCXo+xIkoO7gf1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b="IRRvz/h1";
	arc=none smtp.remote-ip=74.125.82.227
Received: from mail-dy1-f227.google.com (mail-dy1-f227.google.com [74.125.82.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0271C606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 21:00:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0271C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=IRRvz/h1
Received: by mail-dy1-f227.google.com with SMTP id 5a478bee46e88-386bd881d39so4833142eec.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 13:00:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1796590850; x=1797195650; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C9ER5jJPukUBcLbnhXd2EKOnMMMmhMm/pasZ6KvxN6U=;
        b=IRRvz/h1w2jhUX2LrzSzHNcJCHp5GWHPs+odE3LILY4XQQPux9bNFTvGsWm6cyXq9k
         UEuWzp4iJDsBKDG4a5FCna2/ghm1C6Ao+57uIcC+WThZBhbFVM+f7BeRi7z0ZAPQlE95
         Iw8QqzJYPUB00aJ1sXFf/xJQPgohZA0799zuz4AAiEiq/RsxxfWtL9HcddIoueTNg94L
         RXa8hKJRtaq3uswU2KkqbEpiPAYEB+mCN/QNTBv22TgygiCDRwwlUMDaVvjtx6P+UMKc
         a7l1i13ra6LbF4iO9P9Evv0KfsrDC5pj+LbCC+nhzz7+jIZz1Xcz9oRcp5Cp/hfaTnt5
         8I1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590850; x=1797195650;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C9ER5jJPukUBcLbnhXd2EKOnMMMmhMm/pasZ6KvxN6U=;
        b=clxxWzNplCpeU0vbnepDpspsOztF+4AZRlsxwFVM3C2kD3UTjsVH1LZDuzf04C0oAJ
         f+WAZBlXKGTzeBA3ui7GvhK2P+/a/dD9ORx5yRgNpYCAyWBeG4JejCZj6Tdu5nbw3ogu
         Ie9KngJ2ullNUZ1I5YTgs/+E0I6f+MLA/+ODbvuJVO2Y6gLJgbF9F1QzSCF5ecce4HHK
         lhT0BxQxUiSrDb07hm8UZLseEYV45zq/yhz3PXVnu+jghAZoiHJ+M357kG07IelB9RGF
         pFfmsteJ1ltNCZbM/ZyooJr/UtdEBJW4hm4tjZZyW26TcSXN3PHeGRnSjJho6SGp/oDQ
         kJUA==
X-Forwarded-Encrypted: i=1; AL+hErHuiOw6oA2LS9+9rPVQntT4onJaEfDLxIRfRY5K+3hQIXcEP5HLfykbMfccvSMQ7LSYD3aTUKE=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4fdbjU6pmLJwlpc5utbjYr0lkVCKGrWns0wUxvVIM+M4nkwL7
	ReZlj02MxMldjP98UaTPpsqCfHeUqM3JAuEpKElUaUaF41EjWkm7CeEzm2zmZiJL7SOI3Lv3gba
	8yiFqk+brYMkwjIBaFhO60EVDTtrFELZIAs8f
X-Gm-Gg: AZFdTZd2JiaD0IINDgVRoJO48JRHYCIUW0pwVKeKqYH06eF8srSoUcGQYQl9mw5sxnS
	GnRSIwSEOO4JoEedfhqv1Dot9ouUi32tT6KFp5qdd+moAsPoLb2wxrQHWraZSWxwSA2pwkGIxqP
	7f/9Aa8n4be2OSXOfvWbtwsAGFesUpDFcWYdZo2PW5PWk71TfKbOF2MKu5Rl2uvyAKWMXWF0L81
	SIubHWjiinB5887AYuD0Ogtc1WzkoZbAxSTVY+wLrOSH1xlMIluj9EyEppCjMvpX4zyzQhWDLH7
	I4DUyqSVd3U/oYHEihWy6qHIGYVWll8HBbhGPIHARHh26O5qgpet6Qu3VZVum4F9TEoOfi2BR/S
	31zMidkIEj2GEeEhvI674Y3RaLRgVeyu/H16lVmg=
X-Received: by 2002:a05:7300:d107:b0:386:bb1a:bd09 with SMTP id 5a478bee46e88-387520d28a0mr8396119eec.12.1796590849929;
        Sun, 06 Dec 2026 13:00:49 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id 5a478bee46e88-3875219ed2csm1331907eec.11.2026.12.06.13.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:00:49 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 2E4E33417AB;
	Sun,  6 Dec 2026 13:00:49 -0800 (PST)
From: Tim Menninger <tmenninger@everpuredata.com>
To: leon@kernel.org
Cc: jgg@ziepe.ca,
	bharat@chelsio.com,
	dsahern@kernel.org,
	idosch@nvidia.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	slingappa@everpuredata.com,
	rpatil@everpuredata.com,
	linux-rdma@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/3] selftests: fib_nexthops: Check the IPv6 multipath source address
Date: Sun,  6 Dec 2026 21:00:49 +0000
Message-ID: <20261206210049.1022591-1-tmenninger@everpuredata.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179643104959.3146.13111926631613838779@kernel.org>
References: <179643104959.3146.13111926631613838779@kernel.org>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

No v3 changes will come from this response.

> The commit message says the new check is expected to fail on kernels
> without "ipv6: Use the selected nexthop for source address selection".
> That makes this case likely, for example when only the selftest is
> backported.

I'd like to think this test won't be backported without the fix.

> Would it make sense to reset rc=0 before the "no valid neighbor" sub-test,
> or to set rc from the exit status of the run_cmd "$IP route get
> 2001:db8:101::1" call?

Yes but I think that's out of scope. I submitted a separate fix in

    https://lore.kernel.org/all/20261206154325.791727-1-tmenninger@everpuredata.com/
