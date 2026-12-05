Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796433710;
	b=0GbynN48FyoB7f3TsgNn+VdCblN7JaQrGF7eq7JEGIjp505l2QhtLgN5dSUQhs1kKaeb
	 SWAIVyZl+gnahh2znGurM9/ay+3G9rnqZtlwpHwB9HPWC5UPuZmkPbPXswr2CzYCE02ER
	 86iX6xOuNFPSaeOHgLgn8DjUCqTEe9u1iJJOL7EPDoYWf6/c2p656oUoPYp/Nro348jEI
	 yfvuXKl5YxTPS04yISZJ4wO/TzaQ1fWMo3VX78tWHuLS1X6ntQsTTLpDjtTTLzSYfrVPJ
	 Soe7Wl2huEOJyjNhxSbFGtcHkS6E2c2Sw9gYsmw2r6K6IxvSaOLijhijnRMDA/EV4Ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796433710;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
	b=zUfaY6nnD2H57CqQ4j78CnZsSr+QxM26QxsyADKx95Cb2llE6piuetFv5CRvvVRaxtb6
	 2Qrgt9xh11gZCb0GPKD5OLwbX1h8XGGqKiAvEaub+nBBABaWRlLbFrDqigcH1/b+LEbuU
	 AoxyuyQxZHDiI6AJG7Em7cz2+XlVjDHJS8iBQLLf3hgyPaSmoIbh+Ld2MeDfbbdjZbg+U
	 y691nI2VQZ05Glot+924SKcejTP1iZ/6ELM8hHWajTdIk4Tamw2/Q1xgpJuGFzasijpQ2
	 xWkPjGx6JeqZgFsiyn5HCeRqJQP8GqVb5CWRAm3RYtmAbw5RvRQkpXykoskuCAAvgDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLdbrdhb;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135EC606A330
	for <netdev@vger.kernel.org>; Sat,  5 Dec 2026 01:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 135EC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLdbrdhb
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a0880a46e7so1064063b3a.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 17:21:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796433709; x=1797038509; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
        b=CLdbrdhbnKBRsAyP1OuNQqmisYuG83Z+WDT/tRErAVG8d2Mm/phC22OUyToXqb9dk1
         QYMIFIhHIBQUZSZFS1gANrCFGjBeJdxeNCuQGsPRhV/0f+rhOHnNYtkRwMxpnUEq56bv
         sfL0hWRnCYrRPOeWIb+JjPuFSHZhLUFiBq4BpkFd+XfnEaRjE+/XL5oVtlpUwgAa97kl
         YleE0+TQrp8yiW0ewGwLqllrjnHfOfoo5sE/eLA3ezdPtPOWucyAoLm+XYgNrh3NA4Js
         IVV7RoPZYQwI7LFAc4jST2WPPNAz6K8w5e4T8/UpIevg5GT6+5FdCIjWz7aHV/U/N7Dt
         kblg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796433709; x=1797038509;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0ZxeObXWiWPQkakIcZY3X4IMhYiao2jPjyfqLJFQhCY=;
        b=in7KqFATT+dHDT8TbJHnrE87j/Z1wCMNoN224Fql0oKPPCrV7BXn/CAI1ZoQEGzXIs
         /4TOnYr+8BbXuBXOfNmFoQ3Oh/Kxw3tYfUe82ddFTPPoA240Tx3pEajqcbiuJhXASyLj
         Tt30LH1OqMjLWw5waKNVtJJPhm9GMer9nWakcl0Hl+OK6Yv1Nw1NGXxeczDSuqo6874L
         GmGRVbs+oJRerCQ/XI8q/yFJBajsdQyxPGCzRgJ9NL5hRefNgR6YlYdjJmPfooBjyry6
         hTuMgCjjsR0vt5jtvoqcHU+z2nNaCuEN9ajd1ejUXeUHVnbzg6vVjlvxwDS24iEYV7kE
         tw4w==
X-Forwarded-Encrypted: i=1; AL+hErE+mhlTvPKWaunGMBe+ageyfyxr6tWE0KFTvJLssSQ2OjQzLhSTGRYYwH9vnAI4crdfVun9XD0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LxvbL7VaZc4NDcyY4TM80EzBXzusILsgny84+qA1gxsoZg9fX
	P/cRqrPQb0fpOJcd9r1UAJYVLSwCfgZwIyTV79XFfbmZomJFTvdMoMnm
X-Gm-Gg: AZFdTZcYhmPypU2mRzaRMzPWpDTsn10pj3AH1Bac5agltGwy/klp89pkviOxLaIOJ0v
	tzeMZFxPl+rQp0FCyqgVohvPTYnZP3THDXZdeGljvK2l0QmxyPbODqTner/oFDDnzaaE3BG2Aid
	hBsas4IfhuKNeupsRVE5olgKpTYzL1kpI63C+HIhJ7yUR3VI2nJhRxRwH24OWrgC+IpECbaiXBz
	5BTmqJc/hZx1ApRcMFIjG7ucLcUK2H36+hTZqbL4mgnJCOPW8bnTDHV8n6j/7GRvslU1odlRh8j
	2YGAD+gXiFHihpW64jgz+feEnonMF1cVUye/0gzBqr7s07oeHH6fxy1adV4Pd4x4XQMmaaV/mbm
	xcU8qq2+v6cUGCAKZc1qq1Ig8XILkzfXHDYYtzaz6jbxFWvO/YgVLMBjGML2s/pULnhYGDu47Go
	h7h4hF+IFsnZlC0oDZHEXcHmUlE+ZWB5KJB0rb9VNX5SgEgkau8pbcSv0oWTFVcQRgk5MEuvdNL
	968os1tw5X0izB1IuOs5NCdev2jvusj28CHKge4hDWW1bwtBoOGmsO9R8LeAjAxH2zyfqes0K0n
	1PxJ3qrYkDka0B+bFJD7AJ6mA1fe/KqXngZEAZqbBR34krytkBcig4Ly1cD6WzhxvrD4UYahm83
	H7mCmS45ETzlUbfqg5y7MzQrN0kh3/d6Iue7n
X-Received: by 2002:a05:6a00:178d:b0:89b:6041:2348 with SMTP id d2e1a72fcca58-8de2c66ce18mr2483103b3a.7.1796433708943;
        Fri, 04 Dec 2026 17:21:48 -0800 (PST)
Received: from localhost ([153.61.198.255])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de122e9b4bsm2514762b3a.16.2026.12.04.17.21.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 17:21:48 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 01:21:47 +0000
Message-Id: <DNCELO8NT5RN.PNBJWTFAIKO@gmail.com>
To: "Kuniyuki Iwashima" <kuniyu@google.com>, <luca.boccassi@gmail.com>
Cc: <paul@paul-moore.com>, <andrii@kernel.org>, <bpf@vger.kernel.org>,
 <casey@schaufler-ca.com>, <daniel@iogearbox.net>, <eddyz87@gmail.com>,
 <gnoack@google.com>, <haoluo@google.com>, <jmorris@namei.org>,
 <john.fastabend@gmail.com>, <jolsa@kernel.org>, <kpsingh@kernel.org>,
 <kuni1840@gmail.com>, <linux-security-module@vger.kernel.org>,
 <martin.lau@linux.dev>, <memxor@gmail.com>, <mic@digikod.net>,
 <netdev@vger.kernel.org>, <omosnace@redhat.com>, <sdf@fomichev.me>,
 <selinux@vger.kernel.org>, <serge@hallyn.com>, <song@kernel.org>,
 <stephen.smalley.work@gmail.com>, <yonghong.song@linux.dev>,
 <brauner@kernel.org>
Subject: Re: [PATCH v2 bpf-next 0/4] af_unix: Allow BPF LSM to filter
 SCM_RIGHTS at sendmsg()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <axNi4aU78yaigWx-@google.com>
References: <CAHC9VhSDYwekbzzZB3LwQG=hVVX0-wfFg0i2n2Y_MuyAtv7OWA@mail.gmail.com> <20261204163412.988198-1-luca.boccassi@gmail.com> <axNi4aU78yaigWx-@google.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 05:07 PM Kuniyuki Iwashima <kuniyu@google.com> wrote:
> What has been changed then ?  Any context ?

bpf lsm can do a part of this filtering already:

  hook                 runs in  socket types      limit
  -------------------  -------  ----------------  ------------------------
  socket_sock_rcv_skb  sendmsg  dgram, seqpacket  silent drop of the skb
  file_receive         recvmsg  all               final fput() in receiver

unix_dgram_sendmsg() calls sk_filter() after unix_scm_to_skb().
So socket_sock_rcv_skb sees the receiver and UNIXCB(skb).fp.
unix_stream_sendmsg() has no such hook.

