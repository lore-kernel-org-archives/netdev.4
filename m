Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798552629;
	b=hBtDt6oL6qgNghUtSo6a1JlKBNoWnGNwnKdpGSeEYLg/7oE9+NwnG1H+G1wPzlYY5Ly5
	 AHe5GWc9eZW902BRA80WMHBL+JJthCKokEVq4HpBh+DFkFiRNhRjJZaUqBRFUDKWisrS4
	 g0m8G37dVLMxoEEQwbclcMRqG6gawTod2HveFyeEyprHIDaRwOwHOvS9obi6Zf28xAaEF
	 s0smrMobgaiEV8Qa0D1UHNbdVAt4BuN6exrGj6W21wLJ1tvW5mZQ35mPU0aPoctTzw+Xq
	 FvhpBdwFHNiomKmLtWzi2VI9rJSoYUM4iF7tnSH7FwEXKPB8EAspiq8kaNKzFv5nebw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798552629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=4qwSn3RVqIN3BVd38OAz6eAp2Nk7CaogJvb/PWrlAyM=;
	b=v95CE9pfaPHifWP2uF4WK1THBzVQj6R1VH3+NaGCnSU7sehcL3ry7mCpkzipMTxEZebR
	 HZ/FOBwzWzgmwZRX8tG/jeNcAh5O6nJRnrr1RNrKDBwc2Kbdrctbx7ZEK8cxJT8tI17L0
	 6tcsiA8YAMZXheiA/rSLhkQjmok+GBOlA7refqnZuEAZPwOx/VATk+5xFNOefsjY1uCwF
	 iQf9p3QrkqPDSABYOYTLXOFSxGs+toeBVqduzyS6gpPratZOOWy0LkNnFWNrPoEw78a5G
	 760cIYI0s/ODNk05eVuWWIstY5Tqmct6Ii5buzjk8kRH+xE6/5K0XTcgxm7C/sXmFYQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=gWG0VPul;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3147606A31F
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 13:57:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3147606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=gWG0VPul
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-89d6bd67045so3369555b3a.0
        for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 05:57:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798552628; cv=none;
        d=google.com; s=arc-20260327;
        b=YxuUWIHCCU4NwBryzwPdEXXHLGQmNHFiIFS3YisJQkRh8vGIK/kd+KSTwvXsnxCjLu
         uch5biLoIbNOx59k9H1bM4c5SXoNghQn2LRvqsqYYmHqziB9ZDWnl/EgG5rpBBKwdPRF
         HJOl69BKxeW4lWGmxLZq6xXltTMEEVUH5wzwohgQtZCVyVkLAJ2KKcm09br1jHFXPUxV
         Au5nLy3+Xde9T7xtEJBzg9ymL20LoBX2H0h2nt5CkyAgT6mVOmYgIJokloJIVzkAl/+5
         bKyL25vk1QmUiozu804OVw05X7JsYY+vagE/yoVTbOTQxJ0OX2H4ZfBx0aB2f9ZsmqEi
         5jGw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=4qwSn3RVqIN3BVd38OAz6eAp2Nk7CaogJvb/PWrlAyM=;
        fh=aTwNsCyryOpiMrxFUUDlYnK2oXF3T8INFAOFiobQQ+k=;
        b=g2ZVa0cCSPgOtidLR8wHLfcGsVuzw5bTUet698VwGRUgQCuKuw5spPfxsg6I+PnlCy
         0qLiOURKqEhWugatBi4VWFO0eP2CZYhtBTZxG/XxnE8ItX+hXOxegmalQM6Kivb9J6LR
         Z8S1cMdF1qhnhoexbF3FpHhecsYJAvjUe9t2XlOZvttDDzbWq7AqwlzoN+hLDKpwcG1J
         Cqh7Whh8aLdkQu7mT5CvCSJByy5YZZD5psuq+MWPUdCVl/Y8oZexikWETYmeIM2Sp4H1
         xY1dyYn4ImMohrQtzCOvYw5psV+u7cVcGWM8836NRW3CVd1CcWGzvf1pZi+4+C8Lgpe+
         T59w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1798552628; x=1799157428; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4qwSn3RVqIN3BVd38OAz6eAp2Nk7CaogJvb/PWrlAyM=;
        b=gWG0VPul/AljyBgIjcLo83qfix4C08ZIM0cWVMmrfmBdgUPWeIoNsy1DnO2jQpCOqH
         qCmBw66HQEcUrKYJbWEREaneYWSLDxURN2YMPyON3MN6sJYPDC1AQnkuz7WWTFE5HxQ3
         lwAUFuFi8MP/MPHT3miKcMsXTqu8TT02z89eY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798552628; x=1799157428;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4qwSn3RVqIN3BVd38OAz6eAp2Nk7CaogJvb/PWrlAyM=;
        b=pUns4VE8IEmU8HSXJUaXKp5cwe4tkJIIfcuTgq3JwS9UgWz/oAMmozhZag/WdDcAbH
         NZraPFiVGGTwloWhWBXiYp74jcX8DqlSHM8kMjSOXm2zv728kTSXfD0hpOlAQ3jnIoTA
         pGLLsaoZa5dJOQfdGxGTStEOgfTx8QZmL8Hxbm2sVZL0yXGfo3/P96uu/xSJYRi0UP/C
         Cx69D7msZkctT+bIIALiL2Vil4hxysQOSlGWG7c2QpIUe9qx06Md7XANFMde8KktmFkA
         KLWmT0r6BKSneFr6I4pmV/vC+39zzW8UGhSvdmWL/gpUNDIC8tCzyDAN3GQhos4FTs4a
         gq2Q==
X-Gm-Message-State: AB4q+uGyFlAb2fInkp6WYuUTQI4mEfPWds7n0BbFXL2rJpXCl7ht78oX
	ioI4jgs28huOjS9CV23fz2hc9szLxA74e7C96L/CkSDWd4N4xMqmRzP68/xI6JYKL3lPAtyboH9
	16PJBozNK5zJCDZDrTocWkZsjnzaZWV1VT9G97T0G/HxYtaOSeQM=
X-Gm-Gg: AZFdTZfRtf9VRHdTRAGJ+j5rzhwqRHp07GEtmk/TQ1oCiHC294JNlJOSsM0o2U8V6jN
	iLZImOvgFwjom1bq1nbAM9lAH/XlNBVJ1z1/6ifJOoO2ECS9iiUPB/Qlwq1dnZwa1NPvEszaoEJ
	cVIIj9cZnfTDD0KT1j9sZm0SyvMgp4gROTk2S3yVWIxjaLn0880DYVo5FH/pXZ0PqXUV9lc3hy6
	+Kh9H10SKUIfSMJ33zdZzsU379McQaQvtcoRa0CmDmVMFMytBjjIOAczckrPgxnpoTw8RLdwWzr
	cXNd0+HymCdM3M2vE5bxlQ6pNeEtu8qB5GZ/xR/emNm94aKKxJvUKvAXGC7gGzBxbbfoXBQbCVN
	e2KyeMxrqzftkQwPlsfCFu6J4yBakz1R04fmpRXijFZa/jPOSgN+4BrC8x/kBF+zeA6jSAUBiWE
	P5EYPTAEa6IAzXmUYX3YyBpSUmH2lO8Sq+4hIa0PrPDyyE4dyHNOBTS1vsOcwK8dIMLixOwMOdX
	Vno3cnQ0s7SBCfdAHNdXZgulrsT
X-Received: by 2002:a05:6a00:4307:b0:8df:fc99:5018 with SMTP id
 d2e1a72fcca58-8f274c04a15mr13222171b3a.1.1798552627952; Tue, 29 Dec 2026
 05:57:07 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-BA27.v20.r0.20261220192157@mojatatu.com>
 <QDISC-BA27.v20.r0.20261220192157-2@mojatatu.com> <CANypexQ+ckDZQaQk4j+1968kzrh4FrJQRhYqPWdTUj3yBjW-jg@mail.gmail.com>
 <CAM0EoMm3E3H2bafBZN+f+am9tBe6fhdET6Jq8+42C_+4k0x9zQ@mail.gmail.com>
In-Reply-To: <CAM0EoMm3E3H2bafBZN+f+am9tBe6fhdET6Jq8+42C_+4k0x9zQ@mail.gmail.com>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Tue, 29 Dec 2026 08:56:56 -0500
X-Gm-Features: Aa3M54rj0_4v4ktEe6xuKYGEj3N8az0GVKmMn0g4Ed5QGCupqa7mjkQ5DnZjTM8
Message-ID: <CAM0EoMk84kX7GuaO8HRPSR7ZzstQiqZ9iehNMqgpyxXZvtsx3A@mail.gmail.com>
Subject: Re: [Cake] [PATCH net-next v20 2/4] net/sched: cake: use a dedicated
 split-GSO list iterator
To: dave seddon <dave.seddon.ca@gmail.com>
Cc: netdev@vger.kernel.org, "David S . Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Simon Horman <horms@kernel.org>, Jiri Pirko <jiri@resnulli.us>, 
	Willem de Bruijn <willemb@google.com>, =?UTF-8?B?VG9rZSBIw7hpbGFuZC1Kw7hyZ2Vuc2Vu?= <toke@toke.dk>, 
	cake@lists.bufferbloat.net, Victor Nogueira <victor@mojatatu.com>, 
	Stephen Hemminger <stephen@networkplumber.org>, 
	Vinicius Costa Gomes <vinicius.gomes@intel.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 6:38=E2=80=AFAM Jamal Hadi Salim <jhs@mojatatu.com>=
 wrote:
>
> On Sun, Dec 20, 2026 at 8:29=E2=80=AFPM dave seddon <dave.seddon.ca@gmail=
.com> wrote:
> >
> > Dear Jamal - Goes without saying, but I'm going to say it anyway.
> > Thanks for all the hard work!  I thought you were going to rage quit
> > at ~ v10, but you're still powering on!  Great stuff!  The kernel is
> > going to be better for it
> >
> >
>
> In my view, in this human vs machine battle, perseverance and adapting
> will be the biggest factor for survival going forward. If i give up,
> then this:
> https://x.com/DataChaz/status/2134614398220255408
> The bots are learning from us and i am trying to learn from them and
> adapt. I may burn out - not there yet and I wish I had more time.
> I could give an hour-long talk just on this series. In the early
> versions, I fell into the trap of adding "just one more fix" for the
> issues the sashikos complained about. Since about v15 i stopped.
> Note: This is a complex patch (36 files changed) addressing a
> long-standing accounting issue involving multiple qdiscs each of which
> has developed its own personality over the years and involving
> hardware offloads which i dont have access to (I have about 3-4
> private changes to netdevsim to simulate hardware offloads as they
> come up, some very very ugly). So it could be an outlier.
>
> Ive come up with a slogan (plagiarized from someone i used to work
> with many moons ago): "no good deed goes unpunished":
> Every fix one makes in response leads to: a) more corner cases found
> because of that fix; b) more issues sashikos complain of in the form
> "you did not cause this.. but here's another bug that could be fixed".
> 2 days later another 5-10 bugs sashikos complained about are
> reported/fixed by other people on the list. In the tc world we got
> blessed with the punishment because bugs are being fixed.
>
> The biggest thorny issue still outstanding is the accounting
> arithmetic (wraps, ceilings being hit, but it mostly boils down to "if
> you had this qdisc on top of that which is on top of this other thing
> on a lunar eclipse") i.e still ongoing corner cases being found.
> Here's one of the newest: "unoffloading a hardware qdisc after a link
> flap leaves sch->qstats.backlog wrapped" which applies only to qdiscs
> offloaded by the Mellanox switch and nfp and i need to find a small
> surgery incision that doesnt affect other qdiscs and scenarios where
> those qdiscs are non-offloading (i leave a small thing out -> more
> punishment coming)
>
> I keep reviewing to see if there's a smarter way to fix things but it
> is a futile exercise - it may come to me at some point.
>
> In any case, here are some stats:
> - patch v1 went out on 2026-09-22 (that is 3 months ago)
> - mean time between patches: 5 days (lately mostly delayed by sashiko
> nipa not giving its review for 7 days). Worst was 20 days (I think
> this was due to the net-next closing effect)
> - I spend between 30 minutes to 2 hours on each version (and Victor
> has invested many hours reviewing); on average about 90 minutes per
> release
> - Perseverance metric: There are 33 tc submissions i am keeping track
> of where the authors gave up. 65% stopped after v1.  20% at v2, 10% at
> v3 and 5% at v4
>
> I am leaving out many details, of course but hopefully no more than
> two more iterations to beat the machine..

Continuing this drama... the sashikos have analyzed V20. Although the
number of found issues has decreased slightly, my prediction of
convergence by v22 is unlikely to happen if we continue on the same
path with 3/4.

In the spirit of learning from the bots, starting with v21 we are changing =
tact.
The generic _root cause_  we have been chasing all along is
mis-accounting. Over time we went from 1 to 4 patches in v6 and onto
subsequent versions to address the growing list of things needing
fixes. Those demands never ended (AI is pedantic, some of which i
appreciate) and trying to fix _many things_ on _many qdiscs_ in _many
files_ (36) in 3/4 that just keep adding a wider and wider attack
surface of punishable good deeds. There are cases where a split-GSO
change that broke an offload qdisc fixed in an earlier version.

So the new tactic is to split the old 3/4 into many patches, each
addressing one specific issue which were lumped into 3/4:
 1. Counter contract adherence (the root cause when we started)
 2. Offload ownership and backlog reconciliation
 3. Taprio mirror/reconciliation (taprio has contributed to many resends)
 4. Requeue / split-GSO reservations
 5. Hardening

Isolating these into feature/qdisc compartments should keep sashiko
reviews compartmentalized into smaller pieces of code and follow-up
fixes within a small set of patches, leading to quicker convergence.

Let's see when net-next opens up....

cheers,
jamal
