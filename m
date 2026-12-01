Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160898;
	b=AlNLToytyjL+9rpqLQF4IDbAzRJLUyqF8PL3+lLf8BSdPDkbSIxsqILdhBDEYCEmX6hl
	 kbW0ukHmLqsMOMFsmZmYfCguqid5zrR3lGWSYSbXUjF7YJlqb25P0dLXxWEahRlRuIIAm
	 m1Jl1/nW4aG3IqHkeiq4qf1pi6dR7YydcPAE8ErUuZFNVy7UMCHTyfZPmC90T9/zmBJyc
	 ho/S7lU6X9IidpZK2mhP8u3sf9wTG0j/a+7lqBFB3xxUnc0LbwoSCHUQ9HDWumTkVv5aT
	 EOXYK/PQ5anYdGqDXdBTKS1B2rqf94J+XtnSgHHf8LfeX2sVokW+Ffar4JzfqLJ9Xvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=x8r2+Rq4QyoRaVDmt9hWy1Bzgesn2bFxEy9D7/Ax6KM=;
	b=FbsIFERJlkXvIcGjG06cCTFzCXmp87puoumZYP5/TgANRZyDickK4TrGbGDzSJbK/kOz
	 cwEJU3BX7SKOs/TtXBXi9WA9j4VDCi5bi1NLP7k+wkyhLn+qwEMerNlvsaNZhW9ZLN9Bb
	 C2zG7yCx7kn0IHej8Tk62sh0+BDkD6BLZmlYMN5UPOcoY0Y5Z/B3FEYyon4IIBgSyroLp
	 gdbv08vhj4LIC+PMtzg9grYEsWm/xEvjiTSUZ9fFU7fMnK9jpkcJSaFTm8KrQFH/WkxZU
	 aBn1MR9bQObEUU7F0mnIPxgKGTE2y3M3zIthawizM++x+qiZNn9Uj8qfSerMh6xiMRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QffrmDOR;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1097606A322
	for <netdev@vger.kernel.org>; Tue,  1 Dec 2026 21:34:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1097606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QffrmDOR
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso7955965e9.2
        for <netdev@vger.kernel.org>; Tue, 01 Dec 2026 13:34:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796160896; x=1796765696; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=x8r2+Rq4QyoRaVDmt9hWy1Bzgesn2bFxEy9D7/Ax6KM=;
        b=QffrmDORzD7xg/oQ5XLCu08ro5vDu6e3JdXNj2MY2jMlIF4w+IebZWcAf4KSfmu592
         wJbZMV2zKRmpukuC9/RdQk3UapxWiaeK072y4xuDOBOwuWR/n4nEKdqnj1k221Nvymgd
         2GYkOwwP73yBpLRbvb5w/BdrZcARoI1L2nz42YCscfJzEp3KpLA45sIN3+F1hRqonVoL
         MXIX8uVuJLBM4KlfUEPgFuj5kEjPYhkVfFY4N+Ycq2g18hSWrQ/pYr9IpojA8CuLMM2O
         b+CFmeRaucBCeLXdUHoF6XCbmmuj3erFv/ue8OHKPBSfPKz+Q6zUM1FM1aDo5vpIsiyM
         RVHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796160896; x=1796765696;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x8r2+Rq4QyoRaVDmt9hWy1Bzgesn2bFxEy9D7/Ax6KM=;
        b=bO+OMUiHl03HOaA6FAyhsCPkK0tztLzGRZbF9NohvmSGOauhvRgdKj6lcTdRROEC4F
         /QXc1VERTrecwUUWNtsAXRWfbkcwBUkgTB789TKtvPtHg/rHD0sFfbFMOg+0s41Xrj1m
         ZtfgdZDQOhJ3/VC1J4/1b+hPSvtuOHcdfx/lRqmPZJw2zXptvF4WSByboZKyvk4A7HPf
         KCHZ/xmOsw5SNGfpuWHnPkw6yThKVrYnilrSlP7svCK8rmwfbWjKaVKeLzAa3iOk9feD
         eAIX535/NUwWnPFxJ1fr7yru92zg1mr5ib4ltLVhO7z2/71Le3jTQubhsNkf02br3ytE
         1P8Q==
X-Forwarded-Encrypted: i=1; AL+hErEQiPdPABsU9psDzsCyQwL+6I91bCtan8CNtECH0pi5XzsSSOTieZprEW0rGFqBOeMqVo9bY7k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gkAVzVfhbpyM4xk2r4l02/sT/NCClomw9oCwk0IV8FZUOZRB/
	do5BYlWvHm8VuPDNXroCDxFy1RKJFWwQQ2Xd9TosPUtGx8KjxiV2RrnY
X-Gm-Gg: AZFdTZcq3lmpSB14EgT3o+1Pu01Ic79HmicJxR/acs84a1SHtPWROuCgL4GMx7jFDDw
	DEuCPVR2Wsik5DgXBkjszKYpt5NnKAsT1XQnbtPLt3oicSCE35fG9Qs9HczLgZaZoG9f6kpcGmD
	uU3puBNtHZgkr+sUFcKtn3sK4OP2vwdCWExYE/zpC/PfxPAsjggkcbOAC89TdWo8fsFuWhdvtP1
	K8vJKDDik2H+l/glc8wvYevF0FNrta4H4Dbr/mhU+T2tbwNdsm8V2F5C9fnWT/RvZ/5frWSwHYZ
	l2bys6YOmX0LMP4CR4WF6FjUl5XbHZhSypWFZenLdjxkde3YBVjkki92/t2IZeKiXI/qWRv/1iX
	8mBKEvJHG/5OyEhs+BX8CmZezA8HI/a2ON3IOYxQJuQuSOAlnvQrADG/V+O3U3au4dmQWrxICC0
	ImeyidogRXTzNFuE8GvMWx27/I4+RZUeXs2mfzbVx80AaMTwj/g1RQNvHCETWldzyTD0c4cle8l
	BaHQY/zMrA9ZKHlv5OYiVpryg6Db+VXA/dq6CcxdOqNnWGJ+uioh4eJkrjQZVJ/xro6RC9mNYsx
	YqDCA58HfgDd24reALaU3CCKZuEfX0cFe2Gj
X-Received: by 2002:a05:600c:a086:b0:4af:c210:5b3f with SMTP id 5b1f17b1804b1-4bb88817ef1mr793059795e9.24.1796160896232;
        Tue, 01 Dec 2026 13:34:56 -0800 (PST)
Received: from localhost ([2a02:1210:8229:bc00:9511:142f:efae:66ff])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853a1e8bsm847120295e9.9.2026.12.01.13.34.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:34:55 -0800 (PST)
From: =?UTF-8?q?Bj=C3=B6rn=20B=C3=A4rtschi?= <linuxsatellite@gmail.com>
To: syzbot+e1a88d8b7e4cf6b51d85@syzkaller.appspotmail.com
Cc: coreteam@netfilter.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	fw@strlen.de,
	horms@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	netfilter-devel@vger.kernel.org,
	pabeni@redhat.com,
	pablo@netfilter.org,
	phil@nwl.cc,
	syzkaller-bugs@googlegroups.com
Subject: Re: [syzbot] [netfilter?] WARNING in nf_flow_offload_gc_step
Date: Tue,  1 Dec 2026 22:34:44 +0100
Message-ID: <20261201213446.1073301-1-linuxsatellite@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <auYpS96ihQOAR_UP@chamomile>
References: <6ae61c88.6552420f.2a0efc.0003.GAE@google.com> <auYpS96ihQOAR_UP@chamomile>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#syz fix: netfilter: flowtable: extend ct timeout of offloaded GRE flows

This is the WARN_ON_ONCE() in the default case of
nf_flow_table_extend_ct_timeout(), inlined into nf_flow_offload_gc_step()
here. It is the same issue as "WARNING in nf_flow_table_extend_ct_timeout"
(extid 521f7e7e2b974abde99a), which commit 46ecda278f6e closed; that is
presumably the patch Pablo mentioned above. syzbot has not seen this
crash since the fix was merged.

The reproducer offloads GRE flows via act_ct (flow_offload_add() sees
l4proto 47), which is exactly the case 46ecda278f6e adds. I could not
trigger the warning locally, though, not even with 46ecda278f6e
reverted: in my QEMU setup the conntrack timeout never drops below the
5-minute threshold, so this relies on the analysis above.

The analysis was done with the help of an AI assistant (Claude); I
reviewed the results.

Björn
