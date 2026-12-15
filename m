Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797364680;
	b=IkMhxgg/gn3ulmo+TXTJuGgBrziikaH7EEkfRnwvA4oX6h8Ana+jBv3vdwZ284sdIQlp
	 HgqgH906JpKfzPm+j4IJ/kDDO2T/NXSSH9vCGog4vlGukBYNiICIZBZnVqcuFrRiYZ2Rv
	 c7EOOx5QtlbfQwO0JVP/8ul883p4wqrW6xK+cbOH0M5/hLx7w+opZf4Lh9G4qYCGbfS4+
	 prFtn42g0tao5kdUnLo09Pk10ZKdbSAMWdjQckptBsCKmWE2L6tFVOnrit8kRQ48ipjpA
	 H2p3LG9Js66ETIexVigcA3YUJ668h35fVymQHncxMk6fso4QB/U6UhkURENtu4M33dw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797364680;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
	b=4+bphLzI6r9G+gPPu/hCYZnIcUkzPcE93IE9BCuTusifco/rhvhZ9r+8IIs8IKAmQTJC
	 SagQdb8h/ZukQxxKHzaL2+FDawHMsHYdIT631dYfSU1ffTvIDvcLsu5Li8Rg+43NcH6PK
	 Nqgt9DLOBD7jopWLJ0NtnwWf8WkWdIMjQyyThLioLWVexSbS6kl5JZvQYr7jaJHNOTMAo
	 XKmWZ6rDgnFUNaPq7xhdzjkUCS2QarAzYUftwAL7jnE3Bd4mG08Sr+kizRtehJUHVDYy1
	 hR6J6xh9zqGDlPDcKl+qNqAVpHT/RQoepOdj04mMylwyd5Ljmqezl354coqDZn+elwg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=mojatatu.com;
	spf=none smtp.mailfrom=mojatatu.com;
	dkim=pass header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VeUf6DWZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C100606A321
	for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 19:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C100606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=mojatatu.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mojatatu.com header.i=@mojatatu.com header.a=rsa-sha256 header.s=google header.b=VeUf6DWZ
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8eeedbd7ae3so561528b3a.2
        for <netdev@vger.kernel.org>; Tue, 15 Dec 2026 11:57:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797364679; cv=none;
        d=google.com; s=arc-20260327;
        b=UO7dz57oQrcCoht2Zjysix99JKcsU67NROHE/UWgEFr7afXMRIg3MV71AheOzsZrpf
         HTFoN0mK9YeuOUUIHyK5mPAiv9zHiAdQQDQinHmhc2jzpuWNAu+djMMaomVmlpOsjIDC
         +1kVPkjR1ixtU7+GQ/T/cJDlWrdcn/p/ieXsgTbmuRI2lLF8/0iWaiu/8KcSxFReS0Oi
         P8rB5Do2T3phb7hok+N4+asZKr9FZxcMIo53ct4pF5z4LNtxW9RQ+rOBaFnQXtUcArty
         qkVfjlDvl2/clNlQGX9KfI7pWtu/LxGngAMdcm3S6fg2xuE4eWD77mVh6SZCs4mIxg4N
         Ty0g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
        fh=LKz6V3w5++odm+sGqqX+yXEuNrtQ1rj5ZfQmxa/UCZY=;
        b=GA/BB2ajGIYHOAAfcenZ4HbNpup+uPYjNUhyxLVKmRPVJyXzDSwAww8mPxccAOmQxE
         P20P86ZT+awY8OBIDNnRFUjaWeBWNIohmBBRRehQE0UL6I47kqsL9Nw8Mw3dPXLxkoAj
         KhlSIBoYbVS5px/eqgFMUt488lu8SL3FKhNy0CHIN2whzUosVqoe5W8L0+u60of/kCBA
         S6xvIgPuxc2FXEyn+Ea18Ebvg5GJrQAIKD1kCnogJNo3pt1XLqm4EJHq3+egzwNie/Na
         QRmAjE2UJuCte9uE8WhNwfkmKonz+SPGsdYacUURGHfAUfDeTmn+SeSgiuBIbJ08PPZ5
         3xMQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mojatatu.com; s=google; t=1797364679; x=1797969479; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
        b=VeUf6DWZmVDRZC5OlWz8PCsUc6TfwvqhIDhPtDBIdIdl68Pg/l9DB32Df4pizF0Vmy
         pwCK6uwSQpJDVEKOVn5UHosz62aAo4+zsbSgLpY+tGDjYkIlVrKVI/7ZNinh82mK7k8U
         eKXCiAwWYVZpbMCsh6LC6XEO8Dck/R5dc9pnY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797364679; x=1797969479;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oysot4U2RoevpNhNwpFn69oFEieXgrgFnMiUIMDYOlc=;
        b=Q9SCu57ovVv6q1XmG6UlKUUVw1AVdi9OOhKdbKgx0vj17wScwcyhMDiueSmtJxAZC9
         QS6aQsLBRiOos6WJrLsV0yhTHN3SdAKpL+WkI8LcwiyN3EFYJ44Q1OBS7czQehPfcoin
         UNKlp/F+U3qNrNVFiEqLhu4pAlJDcSv3RQQKg8QKzP0uGjILlp0y7aWkAzGahkEGMnS9
         dyyFdpvwUEYDlfz2PabG4pSApDdBwIE85fAzVBWYlItHThwEoj9ZHd7+rj8q/IYq1ID1
         lrYBO98qpfSO+/riuugwYjIXBhc3I1UeBZIO45cBLyE4NdAbCenI498bk7ET6nAZPBvq
         pTvw==
X-Gm-Message-State: AB4q+uF4Rlhb722DWHpCnFhLesq3cL1PYBdsLfnnwMnHXsLGK9mp9Qw7
	p1VtC9MrUL/vK7wxlhlp3R6kol1WXhdWbkko2Jp4KQVUFGbchaI9GqwLiSG8ysXLBHo5wyMWy+K
	GWgxuAaU8vunHSWHEWrjRBsFAXG+PolkeXnebaXW8
X-Gm-Gg: AZFdTZfvJgVNmzTuMVLg48e4O8wUdFLPfn+cDj3HDruEoC2UI5LKcTACWSb2SVtiq37
	8NRQc1LqS5RItqIqqA04xUKi1BTuZBnpi+xfFSo4U/NaoENPbb/H2yOoFnEI3wY20jbYdam5Hjk
	GQKdlTyn48Mapax8lNVQ9Ew+Z+/2UKDVAn73KwBVemyPB0qQhcWBzJ69GM2anzGyzq8VxtD9t+9
	qcwZOHqB8TfFoUV+85wFRcW6wDpLJGNLDpNRZT2cU7B4KJqoO+T4ji+QTtp/+a4qxyjY4+BOsNQ
	6GnDnShN3QEfqsJgE5ZS6QiSMWnW6O43s0Zfzop1c25B11iIgdvuPeeWgRsFq7Ixi7cPE72C+2O
	cFmwlQwgBE48j3DtYunu3oKjgJTAr/LTOTNdB265deNHgFbcvw72cHh1+NidaAe1/28woK/MOP1
	A7WMe9hm3MeEpBXJDP3QI8QTxSIVH+lOY+b7mNqe6fBsNsblq/RBhwxBFQfJydZ5unf3NW0qrxf
	PyWu7k=
X-Received: by 2002:a05:6a00:9084:b0:881:8b53:f64 with SMTP id
 d2e1a72fcca58-8f08e0786cdmr84973b3a.59.1797364679395; Tue, 15 Dec 2026
 11:57:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <QDISC-R0QC.v3.r0.20261214121019-1@mojatatu.com>
 <20261215180733.ntXzcWsr@linutronix.de> <CAM0EoM=ftT_3kgc3ju7G3kDweckbncciG00UbXnVted31qaLow@mail.gmail.com>
 <20261215192719.FnJszyqC@linutronix.de>
In-Reply-To: <20261215192719.FnJszyqC@linutronix.de>
From: Jamal Hadi Salim <jhs@mojatatu.com>
Date: Tue, 15 Dec 2026 14:57:46 -0500
X-Gm-Features: Aa3M54oCbt__hgBCCskI_9q9YQQYiLVX_wJgKwtN-JyKB0YPnWnkpqTiTPoQCwY
Message-ID: <CAM0EoMkjgj6vii56BTSh8SOSKxr=NNXG4P9Uh6SA+Of3cA+q3A@mail.gmail.com>
Subject: Re: [PATCH net v3] net/sched: sch_frag: keep the fragment state off
 the per-CPU lock
To: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
Cc: netdev@vger.kernel.org, Jiri Pirko <jiri@resnulli.us>, 
	"David S . Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Clark Williams <clrkwllms@kernel.org>, Steven Rostedt <rostedt@goodmis.org>, 
	linux-rt-devel@lists.linux.dev, stable@vger.kernel.org, 
	Victor Nogueira <victor@mojatatu.com>, Sashiko <sashiko-bot@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 15, 2026 at 2:27=E2=80=AFPM Sebastian Andrzej Siewior
<bigeasy@linutronix.de> wrote:
>
> On 2026-12-15 14:07:55 [-0500], Jamal Hadi Salim wrote:
> > On Tue, Dec 15, 2026 at 1:07=E2=80=AFPM Sebastian Andrzej Siewior
> > <bigeasy@linutronix.de> wrote:
> > >
> > > On 2026-12-14 12:33:14 [-0500], Jamal Hadi Salim wrote:
> > > =E2=80=A6
> > > > across ip_do_fragment()/ip6_fragment(). Their sch_frag_xmit() callb=
ack
> > > > calls data->xmit(), which is dev_queue_xmit() for a cascaded act_mi=
rred
> > > > redirect and can re-enter TC egress on the same CPU:
> > > =E2=80=A6
> > > > - on non-RT the nested call overwrites the shared state, so the out=
er
> > > >   fragment loop resumes with the inner call's dst, cb and L2 header=
.
> > >
> > > Is this also an issue for non-RT? It overwrites the shared state, so
> > > matters or no?
> >
> > It is real on non-RT too, but the ordering decides whether it bites =E2=
=80=A6
> > v3 removes the shared slot, so both cases are gone; i.e it was never
> > an RT-only concern.
>
> Okay. I was double checking because Fixes said
> | Fixes: 20d677d389e7 ("net/sched: Use nested-BH locking for sch_frag_dat=
a_storage")
>
> Which is the commit where I introduced the RT-locking. If it is not
> RT-only then it existed before that commit so Fixes should point
> somewhere earlier.
>

True, c129412f74e9 introduced the feature, but re-entrancy into that
path was never safe; the shared scratch was clobbered from the start.
20d677d389e7 is where re-entry became fatal (RT deadlock, non-RT
recursive-lock splat) and where the bh_lock/root_lock inversion
enters, so that's the regression that earns "net" designation. The
Some context: paragraph tries to explain this.

cheers,
jamal
