Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840167;
	b=pTRoq7/Q+bQGvLl9BXHdpSuJD52zyJ26UAzC3hdRM9BLsf4S7O3+TF2HaIvwxK5FRClc
	 pST6eZUADr4F1pAjpXuNJYpBLQ4TCKjr+CeIX3emN7gyTIVnd9ge2i1y0WrkQU2mQusBs
	 rweC5BZJA9nR7ObOJst8beZix02ZSNLoNKJa3SwPv1u0F+S933Oc93ZjjaeDSkTFa4Qvv
	 c3N27kLTrSksF4YACdnQoguRKqD9Zjp6AWhJjEVFRAr1PSj0E5ETCdXT5P2pdil8OIn+r
	 v5mlujTZhykvIarlSL0U0jELBFA8DBT6TaG8cu113NW5ovPijpiyrycjnPdAHK0cVaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:Mail-Followup-To:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=pgDUpGqTj27SjvFof4fWZcqrX32nHlvuzvbGy4KuhuE=;
	b=Iu/vzzqyf8NMaqkHBtiSOS1psl34dZIRUiikbGxpBEhWfstdYGJIluM6oKTrE9Ru6Nfu
	 Y0na3XwYFuBAYeoSmfiwUakKL/NVKb0Vc/jsy57p7zGUqEzgVmx88dxQVUxuMxgTn6zDz
	 ZvwbNmX+pUU1s/UalDUnxBC3XbAAjh33Qhq/JpfYSsPgiaRSY5M6LL0ax4HdLklORoMxc
	 8wY3I0nxyXFeLvZt/Nwck2lN670+Q90a8aa/y27yTu4yaekT33+8auSLPyNcHlJeD2zNo
	 1dDaJpLOney2JGf4dwFm/7plOpShjd8f+1lAfsTJrDuMcKNTwQZ224J1SvUO0SdbOiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=dama.to;
	spf=none smtp.mailfrom=dama.to;
	dkim=pass header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TscKTeTb;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64A51606A323
	for <netdev@vger.kernel.org>; Wed,  9 Dec 2026 18:16:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64A51606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=dama.to
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=dama.to
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dama-to.20260707.gappssmtp.com header.i=@dama-to.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=TscKTeTb
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f066274caeso7630585ad.2
        for <netdev@vger.kernel.org>; Wed, 09 Dec 2026 10:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=dama-to.20260707.gappssmtp.com; s=20260707; t=1796840167; x=1797444967; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pgDUpGqTj27SjvFof4fWZcqrX32nHlvuzvbGy4KuhuE=;
        b=TscKTeTbtezaJ0wnVJD5MuufinItLyjtLAfuOMUSob9l05tuqkWlDHt8DgAZjyPiFn
         6CE73BWmxvtegtmKopACUcftUFMH0MOYuIfl87wRqJE9Pnq7eZqUz3YazwozK7PLFlXN
         IK5UiitevZcszLet14CFvjP7Ohb2SgPUd9RzUVZyKyHJ66Oxcoo050OVwPOpSeQAmFwK
         yYSyLxdOrmPDkZ5Dpj2H9dgi+vmyYJqX0QD4qLf2whI+ZoByLhokaB7hhlArv6DhNPin
         tK2RRSHNvJA1bwJnJeV8hpKMEk7iaz84nKJrNyCiXvG+6ihk63RMR4eCGsT3tWJb2P1S
         +7AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840167; x=1797444967;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:mail-followup-to:message-id:subject:cc:to:from:date
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pgDUpGqTj27SjvFof4fWZcqrX32nHlvuzvbGy4KuhuE=;
        b=fUZ5v5S1fhMO+4NFGmSKvDgHb1G/oq519FjnkneffLCNNet8TqyqL39MBSt3EQOaUj
         5KwSZkRls96opUC+fOz87L2bQpNY0RJJzbcF0Ar+kZkemRIh3KCj/+jVxjGcOQ8NHGCM
         iGnjd4Ik9wlCVMNEX2rvpw8pxkKB3vA6YC8vr/fHn/GWCjOkeN0pJ3LvvPjB12cHTY9G
         ulaR4SXJAdMJ6rWoIKSaXZTmrgcsVTXpC/pxIl1aMm8v8VVgNsm1LWQogez/ui1izYCF
         C1u4U890KuHFB506g8fne+zAxN8ImeNVIHF4BzlMzo/w9OK2vP17PrnTfnqvMr4Vt8AY
         Lqbg==
X-Gm-Message-State: AB4q+uEzmrNZbM+9iQdqJd4le9BkQ+hUBUiHmcMqLZjs5IV5w2LwdR4A
	mmmb0eHpLElnpfhw2vIiqgrHYJdOjWqm6We4g6ro1OFgAtYxstagw4oz5aY1IbK+c8I=
X-Gm-Gg: AZFdTZdzVyVvhXbnR4AgJ9UFEVxTq6fBLVCyIf/KInsidN8ZNLiiudnsUcaH0Y+0Sp5
	WGVujaaGwMQCMFRf/7LxhInS6QFfBfB6elCR/vmqb1gYTIXhvlzLs1+4oR7k2SvhBXp3HllHQIp
	XT/luuPxw49zSdp5Mp9g3o5eTkWadXTNtEZOr27EgSjfu9Gf+RXaToLEgCWl7qtz57Wqqxthvwb
	OhX9eNOwYfZuTOylUp0wnwg+7mpXkebMTSJoJeX++Qhun0iTRQdXHuerBdNH1/H8+2L/PeMwyNn
	x1oE8VQPPS3zG84Q0FC1uILTEl8BN576fIKFUQGuX5o9JkFXOg1/cxmZanhv0feu6z2QpbxW4A+
	3ZRfUqZJw5AcyAMMTkcb0O3V1ZJw0bz7uOaSL0mSw1kGNmlcIaiYMiuQTedq19J1xVdY8v/sJjw
	EuaH4TC69DDgjDJ1dpXNMBsrGT5NGkuFetyLjTkolJR/QO59DEIMR8+yaDzPWiEHmy249UTz/ud
	3WIjHyXnzywvJtZoKHVGSpUPJei68P62PB46WMCA6v9W3V59+Zzpfz18uvnmjKf+1o8F85ARSCC
	PwDe3mJYk/ai8OZBqNgAm9aqayZZqe953noOPpJhfPzOfPisjGy3tpO/6p4=
X-Received: by 2002:a17:902:e745:b0:2ed:3db6:2eb0 with SMTP id d9443c01a7336-2f42c599921mr37327075ad.48.1796840166697;
        Wed, 09 Dec 2026 10:16:06 -0800 (PST)
Received: from localhost ([2a03:2880:2ff::])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c555bsm22042745ad.28.2026.12.09.10.16.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 10:16:06 -0800 (PST)
Date: Wed, 9 Dec 2026 10:16:04 -0800
From: Joe Damato <joe@dama.to>
To: Mohsin Bashir <mohsin.bashr@gmail.com>
Cc: netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 1/2] selftests: drv-net: netpoll_basic: report
 the number of polls
Message-ID: <axma5HmK23XQMhqB@devvm20253.cco0.facebook.com>
Mail-Followup-To: Joe Damato <joe@dama.to>,
	Mohsin Bashir <mohsin.bashr@gmail.com>, netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
	Shuah Khan <shuah@kernel.org>, Breno Leitao <leitao@debian.org>,
	Matthieu Baerts <matttbe@kernel.org>,
	linux-kselftest@vger.kernel.org
References: <20261208192840.2808568-1-joe@dama.to>
 <20261208192840.2808568-2-joe@dama.to>
 <8aacf729-15a5-4fca-9e53-e04ff6d178db@gmail.com>
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <8aacf729-15a5-4fca-9e53-e04ff6d178db@gmail.com>

On Wed, Dec 09, 2026 at 07:27:18AM -0800, Mohsin Bashir wrote:
> 
> 
> On 12/8/26 11:28 AM, Joe Damato wrote:
> > Print how many times netpoll_poll_dev() was called, to show how much
> > the test exercised the driver's netpoll path.
> > 
> 
> So just to clarify, this would be the count across the entire system, not
> just the DUT, right?

Yup, just like the original test did.
