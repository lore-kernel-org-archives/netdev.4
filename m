Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=185.125.188.122
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797600711;
	b=IfmkfIe5/lPkmqZ9zyEcgHDIDwFQOjGSW9Pg6TO28fz/4WL0DsTt8fYzSoBZYmXBOhKt
	 ZHyIFWv5nu/mTbFT2JaCXwbK/ofH5Rz4RyOUAFm4SvM3biUfJe0CllBj2LbVdgRZXG1cU
	 4GlP2iUW/7fDXIj8OJTS1iCeY207lah010fqsDEclJzMNFuoLtnogHaM8mPVhLF2TR4BT
	 2Ps/gzb3qlwr2bppgZkHByMfZiYMeyTwqYvbu/otI073GgfVuoD5IOgmxiErk1GIeHM8X
	 562TvOHYqybfD2M0BSyjFaPbj7hVCZmZMzWzqC0fTZBqowNMhsC51BZ50Q3KMw68U4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ONyTBGyzm1/D7qqsguR0hyJlwfhj9z3rB4j2isXemm0=;
	b=2OinmfhlnozjCggUhMK4W5gaAIQoBONXFlMS3vbbdnYzeL+ns/yNB1Faj6uvzVHXpwFm
	 ekH2ic63deWwT3a0TDzSZT3urdumIPdhMkCAKClXZJwkydRbGBYOJfwSPu1WKvEt45jSM
	 kDjP9A3ldQoDrBx+xBflGycHn5RPEIXHfKod6eh7R+2VQE29NLgUiVtPJ8LnmlvkZjZDX
	 WHvEpA2pLq4V24v8RC6eq3GUUBlMqwbDVOU+x0us8wac2zLBeQM+orzx5yYo1HmbsW396
	 aUt9yjcLC25DO7/4BFQNM/XsmcO78RHyMFEclwFinxypqOgKj05/QzxK5XX9siCEKQQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=GFWMHgkh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=185.125.188.122
Received: from smtp-relay-internal-0.canonical.com (smtp-relay-internal-0.canonical.com [185.125.188.122])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA49E606A333
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:31:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA49E606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=GFWMHgkh
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id AA5A5401F3
	for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 13:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1797600708;
	bh=ONyTBGyzm1/D7qqsguR0hyJlwfhj9z3rB4j2isXemm0=;
	h=MIME-Version:References:In-Reply-To:From:Date:Message-ID:Subject:
	 To:Cc:Content-Type;
	b=GFWMHgkhQyL+XZfhPDKSvH53ybpc8V8kntMfeSsugEW0ljWh/OVWkkqxy6FKQeL9Z
	 5cDvq+fTcQhobTTyexmsNTZNvm3jO5GZzToxpZ0MIa2Vnh6/IFEtfBDRb7S1dyUBKx
	 QY3L9xJ9HG4+LjnxkWpX41TIv5uhHkGlwCeGqMaNiEecJfe7bNm1JBMUkaw4+JYvzD
	 1NYuTcFa9ZMEqM+e0GNQbr94GIF5YCXhbSVz2AxhbWYtUbjUyYk4cBy+qTfFWeZD/g
	 scEw1jYKsO+mkcSY56yyJystJ5DcxW4OOVeXKITS+dr4ijmuD0LCIiQ0jH2hOh3SBi
	 gIf0Pa3zkDIBB4g4Y+XGzl4QrmIOw31/jDyYSiPjjlGik2C9HLdHFsQ7EpcclpZ6Zi
	 t7dn/Z5J01s6HxiqJXypgoxoJZppPxpGOK8vdff4uj/MYCTZugxO5bZH/Km3MM8uFF
	 as3Ooi16JsKPBv8rwzKweW0Yiwz1ZM5W/Dvzzjk2vTOQe6t76wyH+2S+bPrZLtpgFB
	 TWQvAnaeR5ACYE6XvSfG+BM7Usbd9JCf7B6nHx0x5Ztj9lpMmQACXfbvDQdSG6Xl3F
	 cNdr5B6mOJCLTjK7kzwKi9P7gYKQXw+Yhk4nVXzjS/HEMVUF5PydixE9xff36OlPfx
	 BEwCoDRUSBslsrJ1UL2nxVTU=
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b608b74904so1765740c88.0
        for <netdev@vger.kernel.org>; Fri, 18 Dec 2026 05:31:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797600707; cv=none;
        d=google.com; s=arc-20260327;
        b=rw492QOxoII51FhCK0vIrTwTMjmbUMAkm86wjvSYyovJ9drDKbysctas6rDNe7FG1Q
         PBZVR6LUNsDsoza25Y1wm95gqEIhQ0mwK8WYQZxu6+XhV/cskPMYRBjYKT3fV9XxLn+0
         6SJWwpvDKx7lEZX88q0wynmbp9mXH1vcgAWBpg72DiIelk4Ms2kF1V5KtVOlHz/jxGwd
         uOQUomcXW72zNqTPv5Flvp3uC1tEjKlT90rQ0AfVoNFTuQS7HXfdbxsnoo+ViZUvpHtC
         hzNNubnrXbu72fHbCc2hAQL95dulxEpFfcK/4XegvIiLGsX/M6o+VFEHYv5dL218biWv
         JeXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=ONyTBGyzm1/D7qqsguR0hyJlwfhj9z3rB4j2isXemm0=;
        fh=wv97h1fyD3adgUTe+dKlWWqSLzM4IqAZBq/+1HGwF0g=;
        b=q/fbZxMjyxmdnDGWi4PrBkQTFSUdfeS6ukdsUM98d+7yI3uX5A7vz0+kncWKjZhTAB
         6Awq7Oq0KYyEqYLTL4stF902nl0OxMZ8OO1DiC9s4rs/j9sXEAeMm84t1i3fZix08ssO
         t6bw6W148zl/Ega1c/t8zJFhXBgZa2xYS2OgPbI1EVOaaDgji2r/MK7ArKbaUPmloxRt
         8RKxm+w3Jjy+Othuk9ikTJluoq0RLU3oJJYSoR4+GYzuqAzqoBeCeJpm/QuZKfN83Fvd
         9M3IGWnaUNoF6p1MPSX1exLLdlKRdKN/OS6SEhL6Qshs3F/sJ9W3ZnIQSB1ORziFQa4q
         KCyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797600707; x=1798205507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ONyTBGyzm1/D7qqsguR0hyJlwfhj9z3rB4j2isXemm0=;
        b=vQ5jfkcdeNUgl42xGTPWH27wHEXf3FXTkDUVVncgD9A4756MLERLeGEPqOVmRVrdLk
         oPg1zmbZwiwNKESDXeYfamlJDhhy4+JuyQzmtvdUpbTPtVDnfx+h3TJQT2cE7GnVJkcC
         dw7E/MEgA1vNI4qFsCGDnnPI2C1zQ3cK79RGz4cLjp3fXtZ/SYxoS6R2+3T/FX7/XZ5Z
         VxJFBJFr6nqPoYBmEg1oKkqs+V3e2OLPA3Guoa5bNpRHm9hkxGOyJi46tJDqTOZJUIGE
         ZxhjkRXOZA+RQeBksdyGon0Ruzi7jYmOACQUpbh5+T7S27psTBE/djhVFX+uu534IvV5
         4wrQ==
X-Forwarded-Encrypted: i=1; AL+hErHuRHfU1R0O/vVAIgC0Lkv5bzl9QmOXWthI+h/C5pNoj3dEn6gev8uER72oVydtN9vS/7VC/v4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEv5ifByQBeDiZorWT3ttlfaGJIrJU9TtJY7qfURMD/KH7tehwj
	FN3Ld3LXOBRkHek9Un9inxOfh527zUSfJp1rmWBusy7E/yQ0fJaH0RNhb0Jws0xB6WtXjSm8KXk
	TXytPrmPPHTQn9OgZcfXtVoe1YkydkGt4mBmHDdKj0uPIZmriO244u9Zu8LXUpjg5i3idFIryT3
	xNbDQsQD8qi9CV7aRNdK2wdmWdLcfr5HwPZByHz+mggtW63+bQ
X-Gm-Gg: AZFdTZeMq/H2KbHAt939hZU5CTUY8CnETQSO1llQYX8VP81kwc/bzZ9dnll/2aZU6pt
	LUpTAUFIEJ0babReqfJQRuvSDILGjfXpyImnurBiGAEfMHNwSIRMf1IMu+XQfS18e1FQP1zTNsg
	fV/nnrrN7BmOSVF3M/QwEmx8wZhX1Qnqxo2CIJDlyAWg81qXuKP/Hq9XOzu2Pktj3R8aSFhjYXb
	YY+hF5SnvKWTJh5Dlb0quKsvrqB2pViq0rYCS/p5Kbw6C4Q8ELkI3YXHOnyU9QMTwOC8MJj3GP+
	Mt1CLtfeyglXtZEY0Au72qqCi+X0YGxF9rMiVogzhK3hI2Zm1D/uH4BBIjrnI9yIFz1vHOyp/sZ
	Pfgyr
X-Received: by 2002:a05:701b:5b:10b0:1bb:cd1b:ced with SMTP id a92af1059eb24-1bc0788eed0mr5499723c88.11.1797600707040;
        Fri, 18 Dec 2026 05:31:47 -0800 (PST)
X-Received: by 2002:a05:701b:5b:10b0:1bb:cd1b:ced with SMTP id
 a92af1059eb24-1bc0788eed0mr5499704c88.11.1797600706559; Fri, 18 Dec 2026
 05:31:46 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208080908.109246-1-aaron.ma@canonical.com> <003f6452-e9c9-4a76-880c-a4e1fea5425a@intel.com>
In-Reply-To: <003f6452-e9c9-4a76-880c-a4e1fea5425a@intel.com>
From: Aaron Ma <aaron.ma@canonical.com>
Date: Fri, 18 Dec 2026 21:31:34 +0800
X-Gm-Features: Aa3M54oxI-sqrir633hWOmPwURFT7SHv2SJYFTGBc6s7caZfEK5q3N8X8mkLha0
Message-ID: <CAJ6xRxVdV6NX+BM=sgs_dZ27mQkFB7Jo5NAcJju9AbwBLGE-Zg@mail.gmail.com>
Subject: Re: [PATCH net v4 1/2] ice: restore DDP state during PFR recovery
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, netdev@vger.kernel.org, 
	Petr Oros <poros@redhat.com>, Aleksandr Loktionov <aleksandr.loktionov@intel.com>, 
	Jakub Kicinski <kuba@kernel.org>, Qi Zhang <qi.z.zhang@intel.com>, 
	Beilei Xing <beilei.xing@intel.com>, Yahui Cao <yahui.cao@intel.com>, 
	Eric Dumazet <edumazet@kernel.org>, "David S. Miller" <davem@davemloft.net>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	Paolo Abeni <pabeni@redhat.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:33=E2=80=AFPM Przemek Kitszel
<przemyslaw.kitszel@intel.com> wrote:
>
> On 12/8/26 9:09 AM, Aaron Ma wrote:
> > During system suspend and resume, affected adapters can lose firmware
> > DDP, Double VLAN Mode (DVM) recipe, and offloaded UDP tunnel state. On
>
> expanding a bit my last comment, after additional tests and twiddling
> and cross-checking with Petr's stuff in flight.
> perhaps it would be worth re-posting your series with Petr's fix, and
> one from me (feel free to cherry-pick both), one PR that is overall
> sashiko clear and fixes (as the main purpose) real bugs found outside
> of intel is most likely to get merged this year ;)
>
> I have read back the boost TCAM before and after a PFR on E810-CQDA1,
> E810-CQDA2T, E810-XXV (your card), E810-C and E830. On all of them:
> - a PFR wipes the VXLAN/GENEVE entries of the resetting PF, and nothing
>    programs them again (an upstream bug, not only on resume);
> - the DVM entries, the DVM recipes and the package survive a PFR.
>
> So the package is most likely lost at suspend, not by the PFR:
> ice_prepare_for_shutdown() shuts the control queues down with the
> "driver unloading" flag, as rmmod does, and FW drops the package once
> all PFs did that. The PFR on resume does not download it again.
> Please describe it like that in the commit message.
>
> For v5:
> 1. Keep the package reload on PFR.
>
> 2. Drop ice_dvm_update_dflt_recipes(), unless you have a readback that
>     shows the recipes lost while the package stayed loaded.
>
> 3. Keep udp_tunnel_nic_reset_ntf(), for every PFR, as a separate patch
>     with Fixes: a4e82a81f573 ("ice: Add support for tunnel offloads").
>     Petr's "ice: replay UDP tunnel ports after a core or global reset"
>     skips the PFR on the wrong assumption that a PFR keeps the table;
>     would be best to agree with him on one call site for all reset types.
> https://lore.kernel.org/netdev/20261209143152.1367868-2-poros@redhat.com
>
> 4. Split out the service task part. Stop the task at the beginning of
>     ice_unload() and in ice_deinit(); ice_remove() is covered by Petr's
>     "ice: stop the service task before the PF is unloaded".
>
> 5. Then drop the reg_state checks and the rtnl_lock() calls, they are
>     not needed. rtnl under adapter->rebuild_lock also deadlocks with
>     ice_dcbnl_devreset() on another PF, which waits for its reset under
>     rtnl (until my "ice: don't wait out a reset in ice_dcbnl_devreset()",
>     now in Tony's dev-queue, lands).
> https://lore.kernel.org/netdev/20261102105346.30739-2-przemyslaw.kitszel@=
intel.com
>
> 6. Keep the PFR quiet when the package stayed loaded (no "already
>     present" message on every PFR).
>
> 7. One Fixes: tag per patch.
>

The patches will be split into four: package reload (1/4), tunnel replay (2=
/4),
service task stop (3/4), Flow Director (4/4).

I've written to Petr on his thread, asked if I can carry it in my
series to complete the rework.

Thanks,
Aaron
