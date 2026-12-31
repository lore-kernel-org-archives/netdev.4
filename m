Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798741458;
	b=nSKl89OSYQ32Q/mGGsUA+DiT5jnNFAg/JpzQjxajahqSgy4NNOhCcSR3LuvqS4W3CFsb
	 pUXdwn42s6hATtycUWwZ73IOxJLghMQGtRy01ZZwY4bl8xdeFI9sfy+EWYfTfOopuS/Hj
	 axLZ/o2X/vEpUwg+3yQ4VjmuHNJWtXdfXe+DBrpD5bZZgfS6hvFcHlCbSOStAzOPHtObb
	 QSuppZkSuGYltQBytjvczc7yC/zvVwNgIAJcEPBybwLlR1Sps7BwjF3reBBY+rH3dxCPE
	 6lJmhtAf7crfqmDVlMXuSNcSxD24VTY7q2oZ9Jxy/AUml6TStZsxfcjxPfEqW4mbgbQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798741458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=aJ0it2iU3yTas9ycfQ0kDnct4E9Ik7GaDIzM4+d0Oas=;
	b=nqNPinTUhmAwSjh2zycL8KP+EHLuipzKrDUHInHKGUzCXiV36o5CP/v3981M07B9xI5s
	 dF8GVCbIhSerECcrrloWDMoBvrYAngKJl5fuaeylqj3HSTYmul3XDpwItf7Tn2UF5sxPA
	 Ph81i3wTNyLkFuLBcQa6HNBEsXkyIrkSk+fpi+CMfmbd0ZWKzU6syNzTKSpLAmdOmO7Il
	 pUyeO0T9PPExFxMK0FPCkSQVKYPyL+3fCRKlmva2yq3/3JKB6hCWYmHks9keGXwE6bA7B
	 3DOc2pnVfga6bwT4KWVqugUwi1JF3+q1NMEoN9OgRMe78YwJ5b2jO0zyu63QRmzS0Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QvSMokP4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.53
Received: from mail-lf1-f53.google.com (mail-lf1-f53.google.com [209.85.167.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F402B606A31F
	for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 18:24:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F402B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QvSMokP4
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5c5ae7750ecso5613907e87.2
        for <netdev@vger.kernel.org>; Thu, 31 Dec 2026 10:24:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798741456; cv=none;
        d=google.com; s=arc-20260327;
        b=dQNN3Sonu89fAKEadcvIyRbtzGnk8mIz8AwYG3SnV1RRGwwhcPJgHkFz/DFwL9nwJb
         YjcnkEZyldZY6FsyDHcycJIkNDiNt0UUoaRYB7t/csq325pUTz5n8zUG32eLmFsiB9Vt
         H59dIsOSP48zkqcdgi+TKReRXsib2AJcFgOjKDdk1EMFygIC2yLyq5WIn3XROsntqPxw
         ap0s6V4gyuSKnGCJM4vvBwPXkWrEKja5oYwQAwWLK9lwJi676FCg9ngBI02PfUCPwItE
         VUCXuv5MSBel2OiDrxcHLZPnRUXdCgztGfptTaoR+RcMNcgj+jghhwapxaQbOCEOzOtM
         2o1g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=aJ0it2iU3yTas9ycfQ0kDnct4E9Ik7GaDIzM4+d0Oas=;
        fh=8+EQXD1u27KlVk9RN2oqctQE61BkjSCBfR63/q8UjbQ=;
        b=DexY1FIr3ahSeTqdVWr7z69eVFMIAupiETix584FoT/az5GBMVACms49wPUY7Ww/xJ
         8Jgf95ZQoKWrAMvmyXPio9jYCYTEmH3W0YRRqNpH5OAOPnqRYQv0OTTGyYece5GG15bP
         p4X+ZnutHOHk9SagmHa9JYYTIHi9PECn98G+3k7DmR4/XpQd8qx64/1pFBnkjgTX8o6C
         HtxwR2f/hteb0dlHiEu8VOrApf4zcBRg97kpLe048dY1DzaFK3nwqMsfzMWe/aYESxJa
         PelGcUm/ogLnizoz04Yr+gWAJdQk0WFzFxTRwQUkcS5cXyH9fFgAb4KHJGxnDQlDUsgY
         uLbQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798741456; x=1799346256; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJ0it2iU3yTas9ycfQ0kDnct4E9Ik7GaDIzM4+d0Oas=;
        b=QvSMokP4Hs+5QZ073ahRvew1qY1y8W7+v75itayrV5AE1x0K8b25ILB32AA+qHWVwu
         VBe02IThTAAlpzbtHYQDnGkrrDCIAeQ5by55M6yayPhTeViGdwpvU2i1DDl/H0uaXbFf
         71/9eOMjcuPcHiFppwU8JNpD78UTSUb5J3gviwrqlvDtDhFmjSBkGN755ntN/IzbL/2s
         F2uKy5uixJoGfCMWboAbHOOE6R/tfq9JF40RMmLw0gG/xyTpeJfJL1u2fVagqFkBvBhl
         jFI7IbAv1aELmuTCdSztLqOfI7dbs8YVIp5n0JmSrQ1JDsOVQyG1wWOysguGKR8lM4xn
         XQDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798741456; x=1799346256;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aJ0it2iU3yTas9ycfQ0kDnct4E9Ik7GaDIzM4+d0Oas=;
        b=Bbw13U6+5qbzpyNVpapHMRPDDRAd0TFxwQ3CsOo/T4Lii0BTla7rme7XbzKDS9KYIc
         4Ok2A2v7ncG6KqrvhQpN2mrts999VdiYli3F8Sl4eKmkSbjjAxph1FUMjw3yVu67bx/O
         kc8lrLO1iXx21zjaoEZ0tYCjmaooZf0OJsgLo66Nr5PqFVLi2oWGVlvs4h6CpStrbX/7
         1wS7FVF7uOl65yE5MRKcf2Xr6ZLLB6FXZUGmGBdA3XkDpa2HZwnvrDIboH4yib+uddRz
         0dgOS/CgZRYcMq7kUOUDPVoVcHKzmzQtTX/uy+2IKCVtxQmQunU+GVpIJv1SLcJGWen2
         6gag==
X-Gm-Message-State: AB4q+uF7yG0HVd6kTtoQ6mBi2kJHg6vxjYg3f9WLnDRvvFPSOs+L8CcD
	N3sUx7Jw/QblFmoVwJVXy0TydqC1zU07kZuAoBERu3zmht+090SRhznHk7RdVkPKya+XAYDxRmj
	+i8mIoN5zhsB3ijK1OaFo8uL7jRa3GQc=
X-Gm-Gg: AZFdTZdMkLr1IHBiWfLU5HN2GqBrq90q7rbWY2i7ImfxDUm4XYupU+2kp/+v3H6NQ5h
	MAK024LF59z+Oglatd7RGsIoScpomKmtijhM+tAjuNWQOLvh8CmtNhXyB9WUpznqqGUIF2kVM1o
	admZTjyxtaUCotjzMqRDHgfwCFCMrP+k7LKjxF7mqC85F+wxjlNXEhMnKuMxT4LQVXV7uy9AmMW
	ix0gcpHG6J585G2GjCLOXh2FKosmwsv8hqqo155pJByffVFaBduHb6xi/tskihLDAvAgw23Xjf1
	umExtmt/pFuv3yf7tIO5S28I/DrgVmyG0sI/791RQcJkw44aFmVaCq0uXN1eYUj6/viKBER4f7h
	cGHNmtGq+67o15qMVEfS25Sa5mk6hSrq4tlEYvIpvqsk5SQbfqVpOp/IMS8EgHJT6cKHamYMlrH
	BW3toX2ggkflzXr8NriL1qVqtRy2ARmlw7kv0wecvv2TRKoTSTpXc3yIGnhsKIZza2JEckojZW
X-Received: by 2002:a05:6512:a86:b0:5c1:79b4:442a with SMTP id
 2adb3069b0e04-5c5a3d2c573mr6489180e87.58.1798741455734; Thu, 31 Dec 2026
 10:24:15 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219143319.46964-1-ahmadexp@gmail.com> <20261229161946.41d1ac4e@kernel.org>
In-Reply-To: <20261229161946.41d1ac4e@kernel.org>
From: Ahmad Byagowi <ahmadexp@gmail.com>
Date: Thu, 31 Dec 2026 10:24:02 -0800
X-Gm-Features: Aa3M54r8SMB5TCGUePDKqrElgrx8tz98HtljO82YkylON-3HTOPjHAKXQHS7gRY
Message-ID: <CAOQiBWM6eKaZ9_iz=LRT5DiQGgPM21zV6rH-ycxg0BzVo2GoWQ@mail.gmail.com>
Subject: Re: [PATCH net v10 00/12] ptp: ocp: fix SMA routing and DPLL selector reporting
To: Jakub Kicinski <kuba@kernel.org>
Cc: netdev@vger.kernel.org, richardcochran@gmail.com, 
	vadim.fedorenko@linux.dev, andrew+netdev@lunn.ch, horms@kernel.org, 
	davem@davemloft.net, edumazet@kernel.org, pabeni@redhat.com, 
	willemb@google.com, jiri@resnulli.us, arkadiusz.kubalewski@intel.com, 
	jonathan.lemon@gmail.com, milena.olech@intel.com
Content-Type: text/plain; charset="UTF-8"

On Tue, Dec 29, 2026 at 04:19:46PM -0800, Jakub Kicinski wrote:
> Could you try to extract a smaller (6-ish patches) sub-series
> that'd be closer to merging from here?

Thanks, Jakub. I posted a focused six-patch v11 in a separate thread:
https://patchwork.kernel.org/series/1257928/

It covers SMA initialization before sysfs publication, fixed-direction
capability, DCF and ART frequency table corrections, preserving ART
state on rejected routes, and leaving routes alone on repeated DPLL
direction requests. I left the broader selector and locking changes
out. I also dropped the FB clear-both change: in the model, disabling
an input could stop an IRIG or DCF output on the other GPIO bank.

All six applied cleanly to net at 32e1a480465c. Modeled regression tests
passed at each patch boundary, including 100 teardown/shared-PPS runs
on the final stack. The relevant objects built with GCC on x86_64 and
i386 (allmodconfig and allyesconfig) and with Clang on x86_64 (OCP and
DPLL), with W=1 and KCFLAGS=-Werror. Strict checkpatch was clean. No
physical hardware was tested for this revision.

Thanks,
Ahmad
