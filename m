Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797482257;
	b=Ft+qryv9omKxizE/CH5E9rdlaNmZTPPg5X8T2l8GAAGQzXVDZCwNyGAW8wzvzuXi9/Ia
	 FvJ2p4j9afm+SyR2XlaMXNeeFQifcgTS2TaPnjaGweOncLKTeqVhVGTLGKKXpjXbGL+07
	 WOThhhyYHCwHYoxxLtmSJ1G+/a7Zk3/jd4whvSCv/Yr6fYMrZCcTgT2E6A0oTFFaxuFC8
	 10uWKM2ZP6tMhZ3wSSkjxMEkPopgY/t0PP2dWsjpnXYWYvOdk/DJBLI+VKnhzBFDRSRPG
	 lo27Vaw5+1oOfM+PBsXWwN7udDFN1Qx8EezX5jVQ7xIhqpP/BRbok+6QstjqdfAgv4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
	b=fLIovwJx0CGHGJcVL1gLStxPp8tGH5F28kCeseqaOhG6lTwcJ9wYWtL6iS569xB51UHZ
	 6GypMqQrSjLj+dzg7vcRTd3G4+llwUiBJPRAJUi8U3w+ibvHs8ZrI8x8pzRl7rXcG+SzZ
	 r/enNni+rjvfyxcEyTarfLrQ+WNzvGvVOmoSs2Twu0FURJgQk7vCnnw+IAzNWoX74vR6y
	 A6QjHdw5oQI+9vs2lLP7yiA09wLw+czRxeLQzlnhP4f7hZh69WtTEpcfrKR0p+HvlWit3
	 7DaTWac94M/tK4TFwaHJ9fA68wag9E0E/mpq81m0O4rhHZMlrfgJICxzazjS7HkgM1g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHFiK7UB;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.172
Received: from mail-yw1-f172.google.com (mail-yw1-f172.google.com [209.85.128.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81EE4606A31D
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 04:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81EE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mHFiK7UB
Received: by mail-yw1-f172.google.com with SMTP id 00721157ae682-8b4d543b6b6so1919707b3.3
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 20:37:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797482256; cv=none;
        d=google.com; s=arc-20260327;
        b=O/XuvF3XjvI2pwZNZ+czbCnxBG9PUXpraV5VLroKKrJYyZoHoizY7f6qyvI5DtqYOq
         NjGLQPbmdP6ZdoNqnRfZvZSmS8TSjkVNFrWDolw4DM+z6tvpofmbfGpcv3Ja8dGKMAHx
         8CMzYxJ7bHZgkeXSXH4UDexp6eiKcEEB4DUbn4+pfyqWs1lHHs/WNJhOstuxuHI5UKi8
         tF5VTI/k4zj7nLE478cWFvWSca/kU4Am4aPAYFFkjjKeCnSmwDRnqt8sZAfRtCFMZ3yq
         oefAXdiEqqy/v7C6T3MnfzVp6VAZLI4HoGRuKiVcFPCUWmdbYD3LWcJMz7Uo7XtCr6X7
         VDrg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
        fh=k3XJ8RyuEto+Ejdg0wGpunWLNbxEVQUvJBthqAIlRYo=;
        b=ssolynpppKvxWL7udSu5+UT1ISRVNG7gI4eK7/RTVtsgGU6abUymS70XmHaWxgHrCK
         EmkqRWQYbU0Ut1XZ/WhV28o19MNY5OPvWy0FT3vzJkII5+ZcbFa80M0sarTLa7efStEk
         AojW14OpoyYo3n1r0KEcxAw99Tut4RlTwmSUOQ8gLf/5ZE9w9b6RmeRUIdCU7B1zl5RT
         dR8/kpUBDcmqicjY+qu47pzPK8i5Sf5+D41iET4CFBkpdhGHrHLLN8LZBcAqtjmALd7t
         qFWd07EwH17Er/jP3EsdJqOsgXVEhVKWao++uBNLOuQ94oqo+aIPbKdsnS6DBhHjFFkd
         kD+Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797482256; x=1798087056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
        b=mHFiK7UBvTsIMr11ySTMVUPi2iRP3sPGvddgd5L3gOAD9KUPBurbNuEuTv2zomQZpC
         YTbHFzVTB91oLGzB4TFYL8g74o/9SzAlWAyicTSB+zQ9zqK2tPe+aNjBODVh/UKjVbML
         hgzgL+QCehg8ou9QKRWXeXhEEZrzCiVR5M3nDXknUZS+gW5OWc+vSnxmTnw/408x2hfC
         SoxPC4s26bDnHWzgjPfcY3/fiUtLuqxmOsTn006s9mV6RQgNv5NCOhuKKsGGQjqSutX7
         c/geMSoIujb7k6Mtp7irr/yt81HrHuPIG6aLud5rIfDvl1FicSoSLTU/H0IQcQqoBKkf
         DKkg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482256; x=1798087056;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pahvFilzUf4osZX8ofB7GRVH/Qj4C3yfQnK4hoU8fEw=;
        b=xhtTp9aZOrlvMP2PggVOJ0WgJexLha4SdVCwBK+5QjsDiy7ZjQZySZsDGOS8+1jBNe
         0c1ooGQQOW8YIn2L5klt6r4BYyUMvQ8+Rw/+cgH9YylHWN3PUh7zUeoQgCJck8W/8yWV
         D59QwVG3kBbG56O0aoGYO+J886icAoD/NyuLiSc+BbCTlcKuRMN/lOaVklcqAj0XGT6R
         0FmTSnRzCnPLYTDiyLZSTS2zSy+5iPcL0WSsJ4czvAb2PfS54Gncfv38X9amLB0oiIcS
         Y2ueDYIFkQLqp46bP18ZMrhFOzUIhol1tw9nxButuHMRiOwGeRK5u8r/wpaGXM1f4fmW
         K/4w==
X-Forwarded-Encrypted: i=1; AL+hErHsk+R3utPZ0agLhUj2pEQplQ6grv/gFsWBq5TB+e5N0HEJoWZ0lAWnZPShOZuAVAwqbLfsU1I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAGFJ7DixIDdJlu5LoowRBCYOqYb83ROKIr9HD8nMsJhKFhuc3
	cwTtsGh+DPL1Q3HVe6zApDXF/JVstcGtjvXoB77CUIU1C3zrHwfXJfQjwXbrUyRs7m3vRiuqDk/
	NeUp2+5Z/m+2kK63nqkXa8OcwIwpIOU0=
X-Gm-Gg: AZFdTZdKuQtb0wF+QfrYi5utNSZ7w3JC5rjZoy5R+MdU81qqK6GVdsNTUVhQLMxOvZg
	XjfJ94GT0qNpny/7sUnckMvCmpF5TOAMudITiNsu0zvKRhusdSv1ywZ+zZuiWyk12+NBtu87hXD
	6SxjY2IIrRLuQT4sbmB8x/UpFZ9DnB6wGK+rCUMhh/pS3Nwy0VAtdd8pUjadizKVRHigPCV9trw
	BkOpucW09rxxNN0p1VVegNNlFI4OFyyFareHe0PtM/25HqCaDhHF5A/Yy9PbD75Qgbs75SMvn1R
	Blwudp4b67jjmlFSrm/uVGXRvEKgx3d2FjjeRWRxctDUkX+22Usem0cmXlOe90Dc08CM8u/zyrb
	+OvXdwX4cE1CzivnOBi7bWR5Pn03bGkcBzTwzqX7/D6uqMTJQkbixr+YEY7RgoqUg7AtMYxdxBw
	KBlgjK
X-Received: by 2002:a05:690c:e087:b0:8b3:2e4f:6bfe with SMTP id
 00721157ae682-8b7d8a1c798mr1018797b3.70.1797482256631; Wed, 16 Dec 2026
 20:37:36 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217034734.253531-1-jmaxwell37@gmail.com> <CADVnQy=D9n4z3CpU0GAVAyh8fQmUd_=+zR=Qr7LMnAXnAx7tuA@mail.gmail.com>
In-Reply-To: <CADVnQy=D9n4z3CpU0GAVAyh8fQmUd_=+zR=Qr7LMnAXnAx7tuA@mail.gmail.com>
From: Jonathan Maxwell <jmaxwell37@gmail.com>
Date: Thu, 17 Dec 2026 15:37:00 +1100
X-Gm-Features: Aa3M54qUcFv13wHnL9HUwIkKfTtUE_C1Gooe1vix9-xGu-0urgAJ0WFAGPu7xbo
Message-ID: <CAGHK07CPCU=Y2-wTzG8p9AT2BVfvdo9UeSfpxyLRiJt4aVFJUw@mail.gmail.com>
Subject: Re: [PATCH net] tcp: fix tp->retrans_out leak after non-SACK undo
To: Neal Cardwell <ncardwell@google.com>
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Kuniyuki Iwashima <kuniyu@google.com>, Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Jian Johnston <jian.johnston@gmail.com>, netdev@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 3:25=E2=80=AFPM Neal Cardwell <ncardwell@google.com=
> wrote:
>
> On Wed, Dec 16, 2026 at 10:47=E2=80=AFPM Jon Maxwell <jmaxwell37@gmail.co=
m> wrote:
> >
> > tcp_mark_skb_lost() only reconciles tp->retrans_out when the skb is
> > already marked TCPCB_LOST.  A spurious-RTO undo, however, clears
> > TCPCB_LOST on every skb in the retransmit queue
> > (tcp_undo_cwnd_reduction(), unmark_loss=3Dtrue) while leaving
> > TCPCB_SACKED_RETRANS set and the skb still accounted in
> > tp->retrans_out.
>

Hi Neal,

> Thanks for the report and patch!
>
> It seems bad to do an undo operation while there are retransmits out
> in the network. That's because, if some of those retransmits repair
> actual sequence holes, then that means there could be real packet loss
> that the connection never reacts to with congestion control. That's
> why tcp_try_undo_partial() checks for a non-zero tp->retrans_out and
> bails out if that's the case, rather than actually performing an undo.
>

That also explains why tp->retrans_stamp is not reset to 0 there.

> Do you have a sense of how the connections are performing an undo
> operation while there are retransmits out in the network? Do you
> happen to have traces or packetdrill tests for this case?
>

I don't have packet drill tests. Jian reproduced this by introducing a
partial ACK
and observed that tp->retrans_out leaked and then the connection got
a premature ETIMEDOUT on the next retransmission as tp->retrans_stamp
was stale. So the main outcome is the connection dies long before it should=
.

> I am busy with other stuff right now, but will ask an LLM to try to
> figure out what might be going on in your scenarios, and write a
> packetdrill repro test case.
>

Thanks please let us know if you find a better way to fix this?

> Thanks,
> neal

Regards

Jon
