Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797080407;
	b=jCo1HYsT6Rk2ic1gELeD9SM0SlBYTsI7ouY9nf16FPjIkH3Ev5TSAzRnYbstt9/dX/qY
	 tTImN+Sk60iURPCX2UuDRw2X72y65u1wmg7IKr4lKtnyUNLdRsOIFaf6+wZGmIvipSXqE
	 mwxNeKGqsizAUUFvRO8laUymiYuXCp5x0184U1iE4H6nzgFhUkgrOjQo0wux+IWXMgQlB
	 8TfSv37ZFsKeQk08xETwW+UQah8b810OwFEBQw6YZbAeeBb2wDPx921AxECmSL68FOxhi
	 ndFJU5sLziLtCStQUUiV18KtVRss1NlBVlhjiCyGAJF5NFXkgnUtBqZAv8OVgezH9iQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797080407;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=p/zVz4dgmkIUFFXeEgWB1sA5YuZHOXbLv4mVi81iDuc=;
	b=kamqvfp95yHHFBhNIeVeJVmAjfLF4jjp3009K6flf48YriV4qrvT5jf6gjDVYdLN3keO
	 wI/+Dvr67lVPQt+bsh7ipQH6L9EX2b1Sy6IgYMHdiRY3GZhad4yzaqNzsybTAA6yt0NBp
	 OHRmuJJiVH2KHFMcElAzXYNAXBxWAGINaW8ZcVewV/csQtSkfErzX1i3A73rCIKMaU0Zz
	 GWpYjzJTSc22aAL6YZnjccRhDnaLJpoKFIev0gQXNfBDClRYrM/xO0UCXEdkIJBckenK6
	 wcv4i/7AWdaNECNenzY6BGynmWfgb6eSlhbrHVAESh0CpM0G3TFQlMl7ZKMB0FhCXVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=co3dP+5M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.54
Received: from mail-pj1-f54.google.com (mail-pj1-f54.google.com [209.85.216.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C775606A32E
	for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 13:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C775606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=co3dP+5M
Received: by mail-pj1-f54.google.com with SMTP id 98e67ed59e1d1-3b405d8f1cfso1013019a91.3
        for <netdev@vger.kernel.org>; Sat, 12 Dec 2026 05:00:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797080406; cv=none;
        d=google.com; s=arc-20260327;
        b=ZHwyjxeA1RLzjrvKepY8SnIxksGV5eNI3Zfyy9eUZSrUp8FEProJ/J6jb/qo1LY1A0
         ExG8lXNXGj9N24xvQteQaxZNoxci7jFbwisfyjSn31EAYB3LdWvMpVMR16WCfUB0B/uj
         YTzQeiZ8K9OnnT6EdJVE8CvpXcI5oiu5uXSrjBHHOEBAInUfSammGFnQ4yxaR7cRYdIN
         ejjRxiWJQhcrU+rAo8Tq8IXdbVPgX2o5Cs2+OdZcnOl0WQRjDILWmpd3WjPQ1YDRfWUY
         vui4J2bFy5tBL5zWnzzXCGe84EcKnupW1ET9A4H6UkipppRy9kMD9NTeaG34NLzOdheo
         eQ8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p/zVz4dgmkIUFFXeEgWB1sA5YuZHOXbLv4mVi81iDuc=;
        fh=xSXfmwE5hXJT+ti7PXaSgb366FJOpd1mnxmcHbMXHRo=;
        b=kXa78rVCVwVSANnvB6PnyxRhpIFVF21QZhRCbGUs6fWTHOaL+kUQ7zM57GgJ62z1Jh
         OLa6cytZq2T6d6UJFrhxrHX90DCOFDZSXQinNB4Y+rcB4I+OXOvjHEkVoyaPXP0CLTuM
         cncEvBj91FOZmXVAmSJmpATTz1eAcNV+qRia6O2SvZXQYVJh/tVCU40yzNuzp7vrGbcN
         rHEtA5D4ojsL94npOv2/uY3qAFD9MH8f61NhxNdHSimjCPGR1i6oYwrjXQxZiVoM/YIw
         mAAY5aTazHbjxdu4+iKHvSYs7sOkCBaJu3tZNjMynef5gi/5fD29pWm01dQLebxPxo6N
         gC/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797080406; x=1797685206; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p/zVz4dgmkIUFFXeEgWB1sA5YuZHOXbLv4mVi81iDuc=;
        b=co3dP+5Mv+cJS2V9IlxTc0TG+j1dkLlRJqgCoKY525ktNYABcSDBEUX+yqJwE4+HgP
         hTLOjAF5Kqb79xVoYEzTdLmqK8vBVhTH89D4OCPmzk3ioTJvcVtgG5ggpkM9pRoerMi8
         dNMeZ/lA//gx7blfVzNhVCAcNlW3dAPXBzNS4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797080406; x=1797685206;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p/zVz4dgmkIUFFXeEgWB1sA5YuZHOXbLv4mVi81iDuc=;
        b=S7+hoEP518yeNzevaiCPdF7+dGzKVnbpAkVuPYT2qBf1PF7EtXRjN6VgQSW6b64MMu
         CuD7FFZSaLoT4RioNsmriR4EBwzZt/2Gk91TO20KUlUZ7dHdVvJdPyK8ov/vyESQKWbX
         M8O7lhKyPD5A+uWgMT5cOLZXYDSoJd1E9/6uUKL8EtBhJA0TJYzRFuaStbP+oU1pPw8g
         R1SqK/cCBFTBeHwMkm2919gRKpd0fBaldslBYnk4M2Q/mqBvDW0SfF+UYA+4BZihwO81
         Sd0x5Y3PLv5oAis1IIu/IKNq8jL5PJ13kpIA0uWcY982zEt9P8lA0CJQDh6pdLMrE01r
         d9cA==
X-Gm-Message-State: AB4q+uG/N3w6l60+ENMQn2kXNUv63CB2h6HUfJL+w7ynZQxpnunlSP0A
	E/jnr6eAlrLeBUiD7Z7T4fpbvR0/DSoKHmpkyIUUuRSAswuAvr/6T/lJXZJ3HWxQzxuiCBPDJB5
	eHHnSWBM8ogwW2EQVtbTUELWp3aZDTTf6dFFNasc5
X-Gm-Gg: AZFdTZdWO9CIu1HOPl7XpA+ESS+DuwyuKiKSpP/89YCTO38NV/GnvzR2eWpfyj7ygPS
	a8PVlNX0bQjVboEwZOKBHtXlvgpV0qwNk2YbqVb1WyDPI7XPKO2fBX2g4aGXEwMbTq7HvqilzUI
	o5JSNiWw37/4Vgbb6bWNILHjPlLun6d15KoiCCJivQjKegYWgx4n0RLPBB2Nns9KSxWd2X+jZKI
	nR+WnCw/GG917q7aTxtehp5d/jKmf1D6UjhpRJ/UepxNtwrzSxkfi5yTidW3laH9gvByXS9+kFJ
	ybvXG77Pf4X8XPy4U6KSD9yZ+AfbaExuPIQHOlIhMUns39CXRocp4bNyj9VRqRobKkOj0drU0AS
	/4vLJ6vKG57lSEV51vzn38Qofx/xXlurB9Xb801gG5YHdkTz+1KEPMdygFZE5tG0LJbMN//zlVK
	CK5A9JK4g+G2s0VXCLdOyvfZYVZdrsh5r1j7axkC0CmY+QQAhIw8tI9ttDKXTbc/VoAFKK+9hq9
	Byr+3A=
X-Received: by 2002:a17:90b:2d4b:b0:3b0:b35e:b373 with SMTP id
 98e67ed59e1d1-3b8e042890cmr1262208a91.4.1797080405895; Sat, 12 Dec 2026
 05:00:05 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-BA27.v17.r0.20261210000809@mojatatu.com>
 <QDISC-BA27.v17.r0.20261210000809-4@mojatatu.com> <87mrqds57o.fsf@toke.dk>
 <CAM0EoMm==_rOm5paOknxj-XRU9uHXrAs090wpDW_GiUGCwiyXA@mail.gmail.com>
 <87ik10syma.fsf@toke.dk> <CAM0EoMnhXay8tPUVuBvqw9p+xq3X6D-DWD9Nn_5z=ud6yUwxsg@mail.gmail.com>
In-Reply-To: <CAM0EoMnhXay8tPUVuBvqw9p+xq3X6D-DWD9Nn_5z=ud6yUwxsg@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Sat, 12 Dec 2026 07:59:54 -0500
X-Gm-Features: Aa3M54rI5gu21OdEd5eZ1V4jESWAjoswano7zWnBAzkWzWD2eQWfkOdDy4UCYnw
Message-ID: <CAM0EoMnZC7mywUhSy0f9hNqm-EeJ+Nwxy-=Ko7LzwQ-BWQw=9A@mail.gmail.com>
Subject: Re: [PATCH net-next v17 4/4] net/sched: cake: resolve the flow only
 after the split is admitted
To: =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, Jiri Pirko <jiri@resnulli.us>, 
	Stephen Hemminger <stephen@networkplumber.org>, 
	Vinicius Costa Gomes <vinicius.gomes@intel.com>, cake@lists.bufferbloat.net, 
	Victor Nogueira <victor@mojatatu.com>, =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 6:25=E2=80=AFPM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> On Thu, Dec 10, 2026 at 2:51=E2=80=AFPM Toke H=C3=B8iland-J=C3=B8rgensen =
<toke@toke.dk> wrote:
> >
[..]
> > >> > +             reserve =3D 2 * max_t(u64, slen, len);
> > >>
> > >> Why the 2* ?
> > >
> > > is for a "duplicating parent" -  ex: netem clones and reinjects the
> > > skb before the original slen is charged, so the ancestors can have tw=
o
> > > copies of the split queued at once and the check needs room for both.
> >
> > Erm, but the clone get enqueued on its own and will be subject to the
> > same check, no? So why can't we just check for the one copy here, and b=
y
> > the time the second one comes around, that same check will trip and the
> > clone will be dropped, no? With this it sounds like you're trying to
> > preserve some kind of "clones always travels together" kind of
> > semantics? Or am I missing something else here?
>
> I think you may be right since the path is serialized by the qdisc
> lock. Note, this was not something any of the sashikos made me do -
> just my own paranoia around v15, and they havent complained so far.
> "travelling together" was not a good choice of words because my target
> was atomicity because the room check reads then books, so two parallel
> entries can both read the same value and both pass. But.. that doesnt
> seem possible considering the qdisc lock.
> I will run some experiments but wont do pw-bot: cr yet, let me wait
> for the sashikos to see what else they find (this is 30+ files of
> changes so there's a lot of corner cases they seem to find)
> If they dont find anything and my experiments do agree with you I will
> still send v18.

Theory proven with traces. And one of the sashiko's complained about
the offload path (didnt complain about what you caught). I was dealing
with generic offload in a way, but I was afraid one of these pedantic
babies would catch up and start making claims on some obscure offload
path and the google one just did. Hopefully it doesnt lead to another
5 revisions. Note: I am not complaining because the issues found are
real which i would never have thought about of "fixing" pre-AI. I am
complaining that the workload has gone up about 10x (although by far
this is a very complex fix)
so:

pw-bot: cr

cheers,
jamal
