Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797234506;
	b=PraBl+9Qf3fWTzxLbUveCAQ9+MwWqSmKwb8HElqCTBIfb7noxcD7MpzmhlfWbwHRGqNX
	 oC6wp2OU4ccSbQS0wMTeOnsUc+2abzBw7GU7q+ODDKldKzCN/BGKnqRORjKSTeCUZj3yS
	 j/QGMrRva4s5HQhzuuNt/fp/yBQ1R4dMdWTZFI5CuYZO8HuXVIvLOWJVO8BONkyOjqoaM
	 GUfCoXDJK59RRWA9fjwGkPduRy5cX0uxDO8XqbkZftqW1O5D3OdGi/t4+ufr34U8TZMUT
	 RMR3bMaFLWZkrx903ztExyEQH6Qu7zIA4O0JcR9+PG4D6BnhTIakFRiLBLTm60XGJnA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797234506;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
	b=l97kA9MVEmiiz/fk8ikMauW8qXE5gt69EidKGsJgeOkMgUT9xaSC3yP4X2/DoME5d+Dg
	 Tz2pNtfQ5qCFhZhIYf9Mj4QV60B5V8lVS2BiCzEDacJdoDY3v3J4pDdcxbEt9sBQU9+D9
	 tJQHoo1yANAp/eOVm7X8ljU74n3fAcA5ruVytgd6ifDxJcclpg5v7+l0sywRCJMyNewRY
	 rcOxzBoUS3+7K422wZANCOT8zd46Papqs58Qlcz9DxX29WpaPbLSsj19Xwmq4F16lNC2Y
	 NIB0qiGE/opV+XORZ2T3CCqicUpmYzZv2S9XfjCjctx5ABKV7ffm2Y4PKfGzUedJnKw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sweB05LU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.49
Received: from mail-qv1-f49.google.com (mail-qv1-f49.google.com [209.85.219.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04C16606A32C
	for <netdev@vger.kernel.org>; Mon, 14 Dec 2026 07:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04C16606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sweB05LU
Received: by mail-qv1-f49.google.com with SMTP id 6a1803df08f44-923e1902276so23618696d6.1
        for <netdev@vger.kernel.org>; Sun, 13 Dec 2026 23:48:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797234505; cv=none;
        d=google.com; s=arc-20260327;
        b=P/qyIaNBLJnUZb1LvBKtCU8c/lB1PvPocyUcMfTwRClluex6l9rQBAwcAtO7/+BJ3t
         GZeshH/25Lr3DpHrbHlykEUfjXoKwx0nv9hvJVk/1OO8pWgwG0e/TcBfH5wkC/WSNtdp
         gUfiFW83b2WCXSmZYgG+VWi7NoIAuDENACaC2CkiRoD1Ds7VT9Jq+c1T63oz5IIjMLzg
         S0UJjG30JuCV3nV/dLB/1Z7QCKpN6mYhgu0PetgOKjo0dUV+uAfnb3werhihedtgwdMz
         3Dqolk7jf/qHKgiZGqh5PFZHu0jUozYuAwCYg+6r8alKGCAupzVn8Pelc0jnJl4s6DR9
         0sLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        fh=Sz1rbH94ncfa5FhbTiHfGkWc6d95hF7uXUQwzclsfdI=;
        b=GSa+D/bUcatYA3mWPRqnkTzztrLTT8+mqwpPmUiwvOW0oaz/9Yf6jK2DK14AOiWa3K
         QfXGsrBG7QBBUoOZDZOEOSLAy8MHkDuQ6uH2TugYddFQyYSqQ88ksTncyIsKbV2vUJBa
         4/b8r2lX2hXPYVXqAhSvPEm2OcERRaERyDrzf+uMwTeylvFjK4cMa5GYkn2dX98SzMcf
         ELwr00PzxazYktPclGSDverijb1GO0cEw9VWHzEhbN4KOgsglF4n5+TEDZyrnmkL+SMx
         nTloppCZgWRzUNXOKlMNq3YICZSbikrof2mOPR9iLUYx3Cp74PVlVYYk2GCvR0xpEcK8
         1Dow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234505; x=1797839305; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        b=sweB05LUoHMcI8bzcGw5r7Zj6dhRS1W1oV9oHhP+p/DtzR8psEfpCHkQlRN+vPOLix
         taE1YclGEG6b79r816IyZUWRnUGpMecyUHoeyB5EB/AbHU6qS+YFOpQ1OzXi9gvXiG5Y
         AGLEvZmn5HokHwdF336JZ0ol3ey6ubYIy2RADCFwXt51dk9QQbI1RkCskoBQSSS0Dxp4
         Y5sev5JZjUveUzf+UK19YVicWv22DqdRr+6aHXzd68X46Dz7SKe+PnzkNwTUPXPoswHJ
         hyJTJUMP8Bn+JM04yxBvZAqhCqFTtPWGiNn/KXqyjaKm10w9+JzJiYph6634WidoWyZb
         tgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234505; x=1797839305;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JkNOP+18ovBRy6JG/nmhcda/hJXluU0j8Qho3j82HM8=;
        b=EvbiI/7ijhSy+LLceqIqT18uuaIs2kqItiLJmAK7/l86UD/yCTFF0E1TsDtmbfb1s0
         i80E4g6CEicyJh+aag0x47oNn2+xXeOpr/48mxOjF2xngnwoHAaqZGZ4GXYvs2lkOmin
         X0zLIq5TicFX1MMi79+aZCoGzNEBmSWoOOqAa0j7ik6kPfdiJ3LHW3QBmC4GzFK0VEZG
         7vc1CWg4ZewuSexeMOqOsphliiQo0/oaoo+9PuatIpN/so64s4/S1mLrmFQipTEer+Gs
         1NobhW25RNrvkIESFpHcX4o/5d0FoGs50DVR45nHAfFxZdWaliqfmE5RuIc+awsA+X+6
         ReHA==
X-Forwarded-Encrypted: i=1; AL+hErFHzOcRisGQtkyAUl8KxI+DNbhhYrlM7F22ThKzqZYJJ8Pe6sTwxutK+Y+ztBz5dIno2c+838A=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBNB3XzRsuuC4iIESMKYB5t/2vIdVWn5h9lSapzCj/B7ZawoL/
	50oCdB6a5BIktjfsQpLjhh5PiOoH8ss4Nf9nqLnWgk+5Cq7COFpnD+obiC9XoLmS6iBjnV+P/yS
	sp/NARj50B/DryN0QEeDr+JMhcwhip5I=
X-Gm-Gg: AZFdTZePC+LVL4fq3bJt5ImUOJ1wW34QMqgpVdaHs6sxZi1iztHyQTLdPdQORQKyws7
	41XMxv3mRKROijt6PAV+J9VCiF+AtiDiXXmYc0wrAjbBPgCnGFDgVOvmI7Fls/lHMKDgXkc4Gcj
	9s7Ta0TaMMog8S9bbj/9M4ZosBK4DrOCuMmP75jGmVmsEbEAOIl5zR/Gz/5Wv1gUk5nON6q7ZfS
	ApDDsbSbgpgC7jVuNHhL/oOfELROWIfGGuuE2ZU1J6V3oeMBDXS6a9pehZAIA1eeesOLyJ/I6BS
	Pz4oSWqHTS8FlMV6bFQuK7vDAJu0lPtdxo5LdgbVI1b8BtnDJfzTFi/GhKz1LXhVaEDppZzjN6F
	h4dg9Yt7AhCZB+431HvMyW+Nsd/bukuuP0McaGbS0uYWGwXa0wVDwEfa9tg==
X-Received: by 2002:ad4:4eaf:0:b0:921:d6f3:2a91 with SMTP id
 6a1803df08f44-923f5d15c94mr112988006d6.6.1797234504725; Sun, 13 Dec 2026
 23:48:24 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210123421.2340826-1-zxyan0222@gmail.com> <20261213112220.533100-1-cyyzero16@gmail.com>
In-Reply-To: <20261213112220.533100-1-cyyzero16@gmail.com>
From: zhu xin <zxyan0222@gmail.com>
Date: Mon, 14 Dec 2026 15:48:14 +0800
X-Gm-Features: Aa3M54oguiG3gEeJhs-cQ7zrWpd0tmsPrkFK7Zq7ejWoCMarnyeSNIq29k4325U
Message-ID: <CAP7veTJmm+sB-K1FMiUmmNgK3jea4oVFg6qHE_rs7qFiTDfxOA@mail.gmail.com>
Subject: Re: [RFC net-next 0/3] ptp: zero-syscall PHC time read via
 shared-memory mmap
To: Yiyang Chen <cyyzero16@gmail.com>
Cc: alexandre.torgue@foss.st.com, andrew+netdev@lunn.ch, chenhuacai@kernel.org, 
	corbet@lwn.net, davem@davemloft.net, edumazet@kernel.org, jstultz@google.com, 
	kuba@kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com, 
	maxime.chevallier@bootlin.com, mcoquelin.stm32@gmail.com, mlichvar@redhat.com, 
	mohd.anwar@oss.qualcomm.com, netdev@vger.kernel.org, pabeni@redhat.com, 
	rdunlap@infradead.org, richardcochran@gmail.com, rmk+kernel@armlinux.org.uk, 
	sboyd@kernel.org, skhan@linuxfoundation.org, tglx@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

 Hi Yiyang,

Thanks for the detailed and very helpful feedback.

> One of the challenges I encountered was the relative frequency
> offset between the PHC and the system counter.

You are absolutely right.  The mmap scheme interpolates assuming the
PHC and the system counter advance at the same rate, which is not
true.

> Whether the existing auxiliary POSIX clock infrastructure in
> mainline could be a good fit for this use case.

I agree it is the right approach.  It reuses the existing timekeeping
and clock_adjtime() infrastructure, phc2sys can steer it to the PHC
with both phase and frequency correction (no discontinuity), and
applications read it via vDSO with no syscall.  I verified this on an
arm64 board: CLOCK_AUX0 reads at ~44 ns via vDSO, and clock_adjtime()
with ADJ_FREQUENCY / ADJ_OFFSET / ADJ_SETOFFSET all work.

So the shared-memory mmap ABI proposed in this RFC is not needed and
I will not pursue it further.

Thanks again for pointing me in the right direction.

Regards,
Zxyan

On Sun, Dec 13, 2026 at 7:22=E2=80=AFPM Yiyang Chen <cyyzero16@gmail.com> w=
rote:
>
> Hi Zxyan,
>
> Interestingly, I have been exploring a very similar approach at
> work and ended up implementing a shared-memory-based solution
> for fast PHC reads.
>
> > - Is the fixed 10 ms default refresh period sensible, or should it be
> >   derived from the PHC/counter drift?
>
> One of the challenges I encountered was the relative frequency
> offset between the PHC and the system counter. While periodically
> refreshing the base timestamp helps limit the extrapolation error,
> it does not compensate for the frequency offset itself.
>
> This may introduce time discontinuities when the base timestamp
> is refreshed, resulting in either forward or backward jumps even
> when the PHC itself advances continuously.
>
> Similar to the current proposal, my implementation does not
> compensate for the relative frequency offset either, as the small
> discontinuities introduced by each refresh are acceptable for our
> internal use case. However, for a general-purpose interface in the
> Linux kernel, I think this is an issue that needs to be addressed.
>
> I suspect that addressing this properly would require some form of
> frequency estimation and clock discipline, which might introduce
> considerable complexity if implemented in the kernel.
>
> This made me wonder whether the existing auxiliary POSIX clock
> infrastructure in mainline could be a good fit for this use case.
>
> Auxiliary clocks provide independently adjustable software clocks
> with vDSO support for fast userspace reads. With the auxiliary clock
> support in phc2sys, an auxiliary clock could be synchronized to the
> PHC through both phase and frequency adjustments, while applications
> could read the synchronized clock without a syscall.
>
> It seems that this approach could achieve similar goals by reusing
> the existing timekeeping and clock synchronization infrastructure.
>
> Thanks,
> Yiyang
