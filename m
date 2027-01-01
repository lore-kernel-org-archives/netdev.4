Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798769439;
	b=Pt/3UCJAAhEqeEI+dzantTveWCgkrHcxevpetysw/Sqcv0ygzw5bFaZ2aW013f8l1aR7
	 1AEfnbaCqA3u6Hb++r7dB3Rz0SDzpSX686O4tNq2d5xyST8dOSm9J/VlB+OrOW6eICLfT
	 /bmb0fe8Xv7s78wMe28a/oLzz/V/4rUjtIaUrlFa3EHnSHgWCRM6i8YiZDLm/U+7zgSWE
	 n2qifBKQQCFg50JhoxBN/wFI8YoY82pq4SakRdpGgkX2XyKokN7KwKp/2e78jS4DLbKin
	 a9AYAWOOMilquTW/yXuyIPc1+yhR0IQ+kh2uQwJArnW2L1Ixj6/JeCNnS5Lz0j7TsxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798769439;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=CqfmgV1E+gewulSm+6JOLNt7LRvj4hbhDBJa95YhgYU=;
	b=bq/mRpba784XqMQvd9eXr8t12HefpjxJUDeL88fq6XnpZoEJITptnNRtjW5Q4uBY6VA5
	 oeCcoyE8Vgga2BOHGnbudtmHL1Ekn57OCB5n4ApBetqt6VeaJwiul3/KRW4jtT/H4/li1
	 FtE771q7XrcbM1vbrobdPAc2Wp0HzMwPZ4xJrR32VyVjQmyqWKWC/qQrjwiMnqoN0vofJ
	 MZA+Sup0EyiPT91pGE/2EKFfzSRh06cizGJ+jP0c8KRpZ8NF2/jcLwLnKrAG92GARrpFR
	 vmk9ZXxnRLnvhFcy5KEum3rITIDmvAExdx4RUPRPTNiZgW2LAEr19F4fNjVtwtLe+sA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="0es/eXSo";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A5E606A31F
	for <netdev@vger.kernel.org>; Fri,  1 Jan 2027 02:10:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A5E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0es/eXSo
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-6825419e42fso3673404d50.0
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 18:10:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798769438; cv=none;
        d=google.com; s=arc-20260327;
        b=EKqvrGmGziEOTY5diYYYJ1++G//J0LqO+gQCc9MRhrZR7gi3PQeSH7zDKFh+ZYkmFz
         Z+TEV80EdhOksk4p2vg1s4DN0HOxa+CJ7yHIVg7WTXHWbT0Tz2703sscSPwUNBxDOAf8
         1PVh0tzzQx1KxG0lNn/G0FGPpqfwcJJ6Gj3ztrhcYgjXPMFqDUgJ2onAXxrAWawyrSWK
         5BO69JM++bG9WxeVLcU9uFyYbHav181s7yAV6ZBIgRrChVuOMeHV45dsWLbqJFEgVeOs
         VahbMAIdi0GtTr/TkEH38ys/n0D0IjeUF5FXK5EllFcICdMM3UJ4Jba/7Uxu9LvakqHy
         uopA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CqfmgV1E+gewulSm+6JOLNt7LRvj4hbhDBJa95YhgYU=;
        fh=CmJ0d+JHguSWi28a8w8ttuuW+tUARbrwXqTsIs1CEJI=;
        b=VfLGaKedXdtoa2a35uOdjNvgft3umdKHNJxAk6z9s238FGUU2QzXq64vRRm47WtKAY
         QrHKqmSj6nmNAfkTMcbc2vPafUvASCcOuXOily+6iD4ROSPEzoHLPhaDKk9jOlLD+lO/
         N8WYUEIsHRJ78CSDxdt/AaO5tfPaOokqmyicmjW8E4Viy87eFlvczU8KhA+ww2d8mvRw
         2ZOQEydNI+nxEDX5RfKrx8n0GwOYQu74n0805DCdOmsl9eOcFfrYIyzkhPVdyHmUr7lS
         7062JWel0YNFBb9WQkKoDVrqtZdqbGrWk8kCkFBWhhHwxPHcZPrpspzYyXZd1NCxnrBA
         C3lQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798769438; x=1799374238; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CqfmgV1E+gewulSm+6JOLNt7LRvj4hbhDBJa95YhgYU=;
        b=0es/eXSoNj4Wa4kF32ofJDpn5IWSVbvjwwNhkdOHTaBk+vN8x3xhhzZVhDz1FTp6KI
         SXKLEdXT4glZI0H9SNB0OYsYbgP1Kr7T208GRWYH2dxTZSOt36hY4484xy1cu0tx30vT
         Bwrnzptz63nlbePZQPy0Q4abMXJIBG+T+J7eOgCjqtPW16ODmDUpv9kkhPTaPrUM3gLS
         ra4BopKpAGryCxv1NSZNje1X9Z9c07Z2CxChc/S20gdmw6F7l2vV3kdCe2k4AgqgBMRM
         AN7mJmJaiLL4iWcV4cCT2k7peV3GfKN+c/4PxMfTFa4g6/Lwp/5r/ogIXO5tNCbBroW5
         b4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798769438; x=1799374238;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CqfmgV1E+gewulSm+6JOLNt7LRvj4hbhDBJa95YhgYU=;
        b=GfAEOtDmXXojD4NL6sO9P8Dpji17P9ZdVSH4NzYDmFXOroc15Ubf/uT8t0SRK2dWrZ
         6D+AFclB0BEbdwCv8oAyIEUuZV20f0F+XIscYaEXBkhOn4S9ZdqLMZhTa6rqNdK6KTS7
         ATzAwIoXsjHRwH+xdTDrQT/L9CIaaVE+PZyc0viYmC0yG0OL6kTxe5I12IU0WBLMZfSo
         BvKQ1MRYYuxeM1ulPuzBhZUub+DhZUEVzKq1g/xzvrCUSo3WuKt6JTxMpQ47j54V0MWc
         6PHWQVEEDryo84sUfrzrgrP5XyhkXYdSd+NuSxltSNZ41yOBR+7tv28poNXGUImHG50K
         P6fg==
X-Gm-Message-State: AB4q+uGgbjmU7NvD/XT+sBOidxCBv+BUetCpe0gIqca5mx+5pmBdrtl2
	xx8uR376Dh7hT2Iu+sF/fEjT2aPWN+/XVYpihylfl0KZ+iidh8ynmWFMdGfDSIPMVOfG3DIqRdz
	VRT1refBiC8/sX9dKckvjdgQ6xBZLmAQ=
X-Gm-Gg: AZFdTZezjX7snaLOjtBh/C73DRFCsZPLcnsDDuaRHiB0R9kg++e5/kIcwgS3RXr8K9j
	EuevDsXFkMh7veaf2P1yCy0gWK30o4hIwG0n8olkwY/3lqfiRJxMjG/1++0bBEoSSSprMezjQ/9
	q8zOiZGxrnfvoRP0i7oAvCAoxl7IiTR4gSGCOBm/tUSWKzCWlsvCCsNFODb+J7pq9wcCo6wPwy2
	vUc3xCppLnpgmq2d+HIwTMiJlQlo/zgZHMvUc297ScRJjYXfUEmUGiy+Lmr2i0v5NuObRk+h/05
	XgDj5hAZ7BTh4WjwvdSWtI6ZeeDyrgctzdwEokrQDHSqu0Z5+sK7VN930d1yuZE+crliOJgotsi
	ht5gmhTtjq8++N6rZLbqhrB/IHp20aVq2drOro5ddbLDv2qAj4fhigHfFT4ZoKHL21UvnSlpxty
	Su4BvnskS9cuqKoX23vDuWUs/ahnNgKtZvBRNo1TL25t/U5dSgAUa7ggTQs5sueseymfIgsw6Zh
	Xo=
X-Received: by 2002:a05:690e:408b:b0:682:2453:34c5 with SMTP id
 956f58d0204a3-68224533649mr7862711d50.33.1798769437728; Thu, 31 Dec 2026
 18:10:37 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CACh_WdwauToKD1OtWXLkJV1VCXTqDKpE7rUYe5e8jGO90ECkpw@mail.gmail.com>
In-Reply-To: <CACh_WdwauToKD1OtWXLkJV1VCXTqDKpE7rUYe5e8jGO90ECkpw@mail.gmail.com>
From: Khoa Truong <foureight84@gmail.com>
Date: Thu, 31 Dec 2026 18:10:27 -0800
X-Gm-Features: Aa3M54rokNlxSts77Z1fh61YkaNfA806W-SAjJADI3ZuQWDy7fG9W66avXeivmo
Message-ID: <CACh_Wdx44YFpKtTC-BEXMF39dvUVQ+T93ZwvxxCXUZkmoy1EVQ@mail.gmail.com>
Subject: Re: igb: I350 with MAS never links with a copper SFP, resets in a loop
To: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, anthony.l.nguyen@intel.com, 
	przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

A quick update: I can now reproduce this with the stock igb driver, no
reboot is needed. With the copper SFP inserted, unbind and bind the
port in /sys/bus/pci/drivers/igb, then bring it up. It looped and
never linked, 2 out of 2 tries (15 and 17 media changes in 10
seconds). With the patch, the same port and SFP linked in 2.7 seconds.

- Khoa

On Thu, Dec 31, 2026 at 5:53=E2=80=AFPM Khoa Truong <foureight84@gmail.com>=
 wrote:
>
> Hi,
>
> I have a Cisco ENCS 5400 with an I350 (8086:1522). Two of its ports
> have both an RJ45 jack and an SFP cage, and media auto sense (MAS) is
> turned on in the NVM.
>
> If a copper SFP is in the cage during startup, the port never links.
> It resets more than once a second and the log fills up with this:
>
>   igb 0000:02:00.1 nic3: MAS: changing media to fiber/serdes
>   igb 0000:02:00.1 nic3: Reset adapter
>
> It happened on 2 out of 2 cold boots. Setting the link down and up
> doesn't help. Plugging the SFP in again while the system is running
> usually works. The RJ45 jack on the same port stays dead until the SFP
> is removed.
>
> Kernel: 7.0.14-15-pve (Proxmox). The code is the same in mainline.
> SFP: FS SFP-GB-GE-T (1000BASE-T)
>
> You may be able to reproduce it without a reboot: leave the SFP in,
> unbind and bind the port in /sys/bus/pci/drivers/igb, then bring it
> up. One of my early test builds looped that way, but I didn't try it
> with the stock driver.
>
> What I think is going on:
>
> 1. The driver reads the SFP, sees 1000BASE-T, and sets the media type
> to copper with SGMII.
> 2. igb_check_swap_media() sees copper and takes it for the internal
> PHY, so it swaps to fiber/serdes and resets.
> 3. The reset reads the same SFP, sets copper again, and it starts over.
>
> Stopping the swap isn't enough. igb_watchdog_task() also forces the
> link down when the media is copper and MAS is on, so the port stays
> down even when the PHY has a link.
>
> The attached patch skips both for a plugged copper SFP. If the signal
> is gone for a few checks it still swaps, allowing the RJ45 jack to
> work again after the SFP is pulled.
>
> It looks like this started on the I350 with fb2308ba16bf ("igb: Enable
> media autosense for the i350."). That's based on reading the code, I
> didn't bisect it.
>
> Tested on 7.0.14-15-pve:
>
> - Copper SFP: links on 3 of 3 driver reloads and on a cold boot. An
> earlier version, without the copper_tries reset in the watchdog,
> linked on 6 of 6 reloads on the other port. 20,500 pings, no loss.
> - Fiber SFP and RJ45 jack: both still work.
> - Pulling the copper SFP: the RJ45 jack takes over.
>
> Not tested: a mainline build, an 82580, or any other copper SFP.
>
> I used Claude to trace the problem, write the patch and help with this
> report. The tests were run on my own hardware. The patch has no
> sign-off, so please treat it as a starting point.
>
> I still have the hardware and can test other fixes.
>
> Thanks,
> Khoa
