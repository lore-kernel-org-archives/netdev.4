Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796354328;
	b=QVL/1GcF9lgX+FSADa1L6tpP6QIzVAD7cZwvLkSbrDVnYvOx1gkMKA0ULc1fmUJfu6Rw
	 Y/W24saf7lomKQsovxLLjABhC6k8gUQ829ilqRxQr/lIijYOvtTZODGWdpeozJOQ8NFXv
	 S3k0gui95OwUu8qAftKoLbzA67jxVk/RuKSFk2DRg+78n/iuIN71EA4Ui5GF8cVamfvau
	 D2UK5vIAhBWWshmbP9boyskUmzFUGqZ1PNNPSu+iS1qX16MvswwFUvNeenxi44JmOiw8u
	 T+0au8jsOAyY85I6bXfVuBShd6MlVsuaT0EeU6DHw2aLSZOljIwSPC5ZQNAb2FP4IdQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796354328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=3yd4+HBox0aQxyJpv71ypgVUt2SSAFLBSNuvQp2pvpQ=;
	b=kS1/D7DDoApT8OoLg3jk4l65Lf3HTeYg9IdzKloLWOiGie3loYeJ01/k4llbqaR2l4Ai
	 ueY3Pc+zkMDTvBkm0jt1ZmXeCIWTITeia0BZKFZFo9ipnNBIe712U1nSQA1sPE8iAFVLS
	 j49TrQQozkyX2nIfLyh/m6IWtrzaTau7HiN1MIxbCrDY991rrXEwZu3cmi84IXuz0MkaO
	 s5ITvnk/n2VwAnIp1YiWfzShagg1unlYLDGEyM65FpxVqibzCKI6WhlJRN/F5BbtowhRG
	 WzYj4s3uMmUgmRs1NPq210kYzNh5xrEDCPLLi+FCbv+AhwbGYIY6cY6dp1cv5S/Mopg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqCQVX0P;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3BFB606A32C
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 03:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3BFB606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqCQVX0P
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94a7abed56aso44318185a.2
        for <netdev@vger.kernel.org>; Thu, 03 Dec 2026 19:18:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796354327; cv=none;
        d=google.com; s=arc-20260327;
        b=JWwWDnans8G8yWXG8hjEKq1RTm1xcloM5gyfhwylEbOrXT1viA8T6SlVBTqb+dtPDW
         AZOOJFnKhUFHPG8zba/Q1orTW77tHtSsBmpkTQjrgPcAPAawkbMviz072BxQ/1rJOpck
         S1i25tfffp92K+b7nxYxNZ2HCygD9Perekxxt4LAZcBF8wk2vN/HmqKrGjs1oFb7eQ0T
         F+wF0KiLPRqPfeurrqySohnxmoZvaxKobKBdGpi5A7n9tx8dqy6b3ozD+YD0ZLpj8JCv
         Ta4OLCB/fVJIsAKgH+mqLZIv/x1cySJQBD4whquMKhi7SPCJ2l1vD5/2YnAVCG2ivoNQ
         wh3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=3yd4+HBox0aQxyJpv71ypgVUt2SSAFLBSNuvQp2pvpQ=;
        fh=OJuf4ixOwgLNFo10TZz34qQ0N2oQYzWwQEnMwASXtJs=;
        b=kdkwxfQYmcWG8FdhcL1MUTOCZqEg8npPSFC1AOMHJJAWJkvdGpS7UjLfopWdTM/0WY
         n/3yZkWMiYgVQ6QXSdYCZM5+1M7Tuu/sm/43+JLpYDDOh9XqqsTMTVd/WUHMm0NZz0dC
         djzOWRook3fGeuIuZ31pBc79mdNXauyzrSzYp90b8QZXenObNFdty3xnEr65v9F9wWnf
         R5w0XtR4THKKCDq9b0zaDCBMwLaUJoGaK6tYwQuCK783vww9IJafNyTAVC9trQbOvKRC
         oeAqD7tWPVMGZUIIwU0OQS0CsreBI5BxzSen+lKrkRbQ30Lg0r082iSWuhqMko5DgeBg
         CKQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354327; x=1796959127; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3yd4+HBox0aQxyJpv71ypgVUt2SSAFLBSNuvQp2pvpQ=;
        b=zqCQVX0P1C311w8EDE0lkny9JGCOrg/60mq6gQ+8IPXdKRWJ9WLjARE75RC2OI3mJc
         6F16yTO5RzjKC6k5gjYZe5RTSM7ZKH0DS2CMnOCe6FORmjub039i//UJAplh4sjs7958
         FtvnKu7uMflELjB9jUhzDVeytJ51DyIWQRt21PJNnpLhkWd1O6QT9aNFMoccFhndONo0
         9y5sB4CquqDUHBVrJx9NbrdEjbWqHaM1lN/R3FZ8tclFev8qfT2MsOHTTG/NKT8Rk2XX
         DC0GuM4TVzmTnQMKrCnEt1FsbY8GEQXt4KCMP8LO2ELSevRflO8fJRGUzMl8a51WS6jA
         iB/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354327; x=1796959127;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3yd4+HBox0aQxyJpv71ypgVUt2SSAFLBSNuvQp2pvpQ=;
        b=LmgKoyUqjt0sgNzMRtSJowM2DxwsM0jLaYfous8Vd7aKs6rx87h+QQh7DzYnt4zajc
         dil1vwXET9vHd0uypjNGOP6ia2L8fi6BK9uRg1BrMiZqiShauHEWV1GuDR3Sk+c4hy5R
         AvL7AOcD/VZ93qtWzSkzQZ3h7g4SGhKMHKkYmErd5OsHxVCQemSKVvOtl+nEjqDcUcPH
         tRqCsgbTAtaLL1Jd1ftdiiWGoKrpqdvDJWKmUiv2xkqSBjavxl2OCHZ3sr1t3DWGT15R
         YOj7Czut8VHslN3eaLN4n96xV5auFvIOOQlCriAuewqRf8zwB5vvKa37pwPgJ/WnAHzc
         mNOw==
X-Forwarded-Encrypted: i=1; AL+hErG84Y07XKgMRec3d+v1eNVvVi9Z0qGzdt/f3wsyDpubslGDY0lovDJldRyZNw64gUBM9Nioto4=@vger.kernel.org
X-Gm-Message-State: APuU4Z/hgd8wLbZi7Hnw3TNTO+vwkzglbp6Jyv7YIEoeS5Wrn+mi0XP4
	1xiVWA2Xr6ROci1VeC4n+oH9g18KgwsDG06MCZOh40sHTchWCPMpOrCs2Eupenq2Dyg8ESEKHNb
	YZiCkqAEiicwcf5HjNeGbX3tuGxodECg=
X-Gm-Gg: AZFdTZcehI0HGZHgXshJ1uD2PVyLxFnlPaRxQwAYvw1jEKzYOCdqH08jzFvhpX01z0s
	vyvFMlYaluvzAZtdxjFVQNLdcxytIziLMNE/okqLFY4Zg7K3z/Qf1z2dumHDzPuh9TB1Vh+8f2O
	vjKJBy9z7dr0DLtvDnQhXDfDll8jRlRopOKg68L0q78OOxiLcNtvqidkeZ85eYPvCq7YK2ZYX+Z
	WWZ5IjIrDy7dkT5HixqGQHP6hl+nh4pmqR6C1JbbnsAfU33th3p32xIHDRx2g8EEXbeMkHi2ys0
	DbFUqzObXQ5LXRmVIv4VFx9xDmcgNhjlNW9/DW3xymh18LEXGOaIOc5Q8T8US0OpcsfLe/GJHF7
	V/0NxgibqXkDOmKvMd/fAE8kHDVD87xyuo38Rbw==
X-Received: by 2002:a05:620a:1999:b0:949:9926:868f with SMTP id
 af79cd13be357-94a827bae21mr105395085a.17.1796354326769; Thu, 03 Dec 2026
 19:18:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ruide Cao <caoruide123@gmail.com>
Date: Fri, 4 Dec 2026 11:18:36 +0800
X-Gm-Features: Aa3M54qqMRSGK2B1UrQARh_4CiskU8DFWGZrW3ESvDSbr3YE-Az4I6BUkukglC0
Message-ID: <CACveakQ2e2zmNdMZgE_LMy_p3EKCXOSXqFRDYcGWN0YqXW3h5g@mail.gmail.com>
Subject: Re: [PATCH net v2] l2tp: bound the reorder queue
To: willemb@google.com
Cc: Ren Wei <weir@nebusec.ai>, netdev@vger.kernel.org, edumazet@kernel.org, 
	davem@davemloft.net, kuba@kernel.org, pabeni@redhat.com, horms@kernel.org, 
	gnault@redhat.com, kuniyu@google.com, michael.bommarito@gmail.com, 
	alice.kernel@fastmail.im, nicoyip.dev@gmail.com, hengyul@cs.unc.edu, 
	jchapman@katalix.com, Vega <vega@nebusec.ai>, netdev-bot+sashiko@kernel.org
Content-Type: text/plain; charset="UTF-8"

> Please address the Sashiko High finding regarding repeating stalls under
> the fixed 64-entry reorder cap (and the two Medium findings), and answer
> the sinfo discovery/testing questions before respinning.

Thanks Willem.

The bug was found by an LLM scan. It was also triggered at runtime, not
only in theory. In a 2 GB x86 QEMU guest running 6.12.95, the PoC floods
one L2TPv3 session with copies of a future Ns, and the expected Ns is
never sent. With panic_on_oom=2 the guest panicked:

Kernel panic - not syncing: Out of memory: compulsory panic_on_oom is enabled

The same setup also works as an unprivileged user inside unshare -Urn.

Sashiko is right about the High. If one Ns is lost, the next 64 packets
fill the queue and later ones are dropped at the cap. When the head
expires, nr jumps to the next held packet, then to a sequence that was
already dropped, and the queue stalls again. We reproduced that on v2. In
v3, when the queue is full and the head is still waiting for a missing Ns,
nr skips to the earliest held packet and the new packet takes one extra
slot, so the queue never holds more than 65. The same test then delivers
every packet after the gap, with no cap drops.

The two Mediums are also fixed in v3. Both enqueue helpers now return
false and leave the skb to the caller, so cap and duplicate drops are
counted once in rx_seq_discards and once in rx_errors. A drop on a dead
session is counted in rx_errors only, on both paths.

The timer and the receive path could previously both unlink under the
lock and then deliver out of order. v3 adds a reorder_busy flag so only
one context drains the queue. v3 also drops an already-queued packet in
l2tp_recv_dequeue() if its Ns has already been passed. That drop is
counted like an expiry drop. It does not clear reorder_skip, and it does
not move nr backwards.

The noref dst issue is pre-existing and is not in this series.

I will send v3 shortly. The commit message has the discovery and testing
details.

Ruide
