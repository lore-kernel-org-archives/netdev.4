Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.214.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797414000;
	b=5XhDrrWcF/GrMKZGcv0zsizZ+FpJKTRPpKka3iRj9IxGrM75KPXJtNCf2itXju5puR/B
	 oyvoUNPm992m70WXsrjCoMmxEJyeR3KUYUIF412YO5zvBPFojTUQz1dDjQmrx3TmFQPXq
	 3t85ASRl67P9ut+Ao6l0IUjmcuvFfrpOrzzZUtDEBpGS6T9YhdPoc7poHPxFQTGxtmuyj
	 JMbMgVu3UMKHT23LXwl3xGfsgdB3TfCWerylNSK279PY73A1IPokZR6k2I7AX6CsKkrhA
	 /i/U0RhtblyWwPdBGbpHW4SU45sSZctnXz35Me8MuFdfgVX5we7UDKIx8aLH/loBsdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
	b=4X2+1DJoNU8QONhhdx30uRQQLNcJHRXHQFVFUcMzaz0rJ20DjJGONkamUdoyRoNNjeTn
	 kwUiMgiVrMg+YX7pIJjjWyZ0No48F1XZ4xjSK+Dazcl7s3xTb/iME9yhjr52L0fO5LSBi
	 4H3CTwz6pgVaLs94CfqO8tlqJlrMWZLZX0iglXuNCghcLAYMGERrzkpf2hjnC5Y40UUdC
	 E8F3eRwtBs6SAZqpSOsM8nmT0UszE/YsDKZfQN62nXJ8Jlh1hgOAf7BgFTQJpFhwPKt8g
	 89RrzH5yallT4/zFLuu/XzT+P9laKOhNkjWVOIlzTc25YVqLCia8arc/Wm9CMZ9iYJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XCptZzSt;
	arc=fail smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407AB606A322
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 09:40:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407AB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XCptZzSt
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so47035ad.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 01:40:00 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414000; cv=none;
        d=google.com; s=arc-20260327;
        b=duofzPC55vf/6lKszSOfRoEmROE7bN61KNkdliEzk/XM8SGHwFIZRSf6qS3qAPfCOR
         LMF30httTUu1iWxtZh2G8TQKEJidtZ9lXgLveJADiwGPcCnTdXbsq6X5ppc3LIb+9S2T
         iw2AQslSJ8OCk5VyRYVrr+GpJg2Z5oiX+cEQE0/CAI0BAk2mbVWJ8hH0GPNwT/9BdPj/
         kC0Yi83nsNSZGq/hw6NvHbR7hW9l9tMs64UUtWquhPF9/mwBTUECpAvvXp9JhXz/G2o+
         dwc8rD4ZvO+ShaL6A2hzgWHoQ2/P1/k8bhXIDkBKm6FzSxs/oPCeKdQDDx3Y2OWVtYwe
         Px8w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
        fh=nMKUiSPLUh/6dgPwKVVsmQy/hVn4QRe1oPwgGiQPv/Y=;
        b=PInFALjJqmFl93qzZZnNXQD53AjLqjcR+Gn/np7wakQ3AEQj2njhPHKcMhldQAsZoz
         ZIevcxoeU/KwVg1CvcmDBsmAUtsMRre+iXlrsk1kNcr5p2fWPBui3Um0MzERjUs1Sxs/
         GrZhnIUg3XkvpRcGFB8iwTxe46qvXgav4sz34EVtW3ENZhO/q2JlBH0ML5z1npjj2Udb
         +BHAteYAR47kAgeR4t7ImXG9kuTIPepbCkLHhUuOFcWEUZAA/ydqE4E3rd9+UBjNtKab
         lIPY3tkpT6P7QKxFiRpx1EeqK+Y8L5N8BIn2NwcJ6friIR1OFEakptouixHiXIPjuddY
         OhSA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414000; x=1798018800; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
        b=XCptZzStC1xMPYf0LCP0+juDOfOpjRyc+09+aV8tHbJIMFYuT4GQN08F5MhvBz0tql
         ElK5g0j5xocPNwanKOc81+EGPN3DoKCkarpjFJdmIFvv7RXg4Grh7rkf5A54PMCH8/PO
         S2VWpLzjFoYzREsj88O0qIhCE9cUKQg71ux7mTlcwqACaPv6y5izPl+U6cI6U0YH16Gd
         Qo42YmVWkLyAd/G0lh2RIUPTGJ0nq/Bdis8NfiCyNS0DwjxOgHGS+NQlIC8dhFaZyQZf
         5Vh2kJKlipbSzhuNQ7z9OVRU87DfVPD3dFfm48su84ObFSYvYi8/OU+ZzH9f2B+oikui
         Si9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414000; x=1798018800;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=w1kpiNepSDfZZnufttmsC3go3yRSFDIA/WHikzj0PPI=;
        b=z73NNjIR/n92yASEnzyQA915arfqV5hAyr7wGVWylzK9T8UJz2XhUisUqZoX4SmQUr
         YM6sq1wgXhvjSBDxYFOQENTxlovD/gXq9zwu/sbyegv7IBXIokx9SCRuQiqqLsMzLg4l
         J0VKNqCPyruFIUR9Uv377A0RLZIAAlrVljM97UJ9wBNZZc0gyYh9LHiHPCbTTuYYUsfY
         iOaSp/Cy9MxeV71hmsV712gquXzfKsQ9fT+oWqVe4vmaF2E4xarqCkOXWy/WPrj8UMWa
         wVnREbvg+rN9azHumWZJ6oSTWeqgnH5AZpA64+HjfL+1N6nuNIz2MoWH/RrE144XYAhZ
         lzlw==
X-Forwarded-Encrypted: i=1; AL+hErH9MZW77UQtyFOgWg2jg+cgVMOn57v2mEEjZjwRJmZrP0OGSO1KBVYChcWXGKylmGKA8ywspOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTF541xmD/dp9RPWQLtqQYGLpW68uQq8Q7kr8On9dxE2J8KvO1
	scO/+sO3OZDYHUuNFid/WXHnW8PkOCVCO+ai46wdgyXhrQgqQzs0sZoPR9y3HX123xnBc0paCST
	oO+0/VDX0L5As4MxeuGLl6K9cihKxCUSnc9ZCyj/N
X-Gm-Gg: AZFdTZfhFAMCwxcZCrTyqLyDQZbe18OVpyYvEci+81Cl6Vs0rFCoSehZZuz5GFu0Nox
	jgPcvCu4qWs+5alRp9ja9Gnat73iHGJGhP+exbynpzItU7H38BWdsK6yDNTuf+KficvhE8HNVlM
	TT7G9pO7+zfGWALkJ7ShHPctUEx04xdo0PGbukTHVl7ObOnZnII7mvLgS2EclWiECcGMAzXOJ6x
	b9jALXm7cYqR+M2WvCwlWnNa9TmkU+anW9zIN3OG5FYEQz75UnBz4r4uD8RL596zmozMxsfJQ3M
	rAZicxo/XDpaX9i3LlPGk5BR7m1m0Fq8a7ayFJgN4bqmu/ldWmBfa42kxT8u31s033DS27DLKNx
	VnNDrs7mPGqtSL0fKDPmi/PTkBhdirpi8Fjb+VmmKkkUm6+AypNJduwJ0emSUcDBVqYd5fb4C3+
	myQNBkdMdMmOKivH4a
X-Received: by 2002:a17:902:c942:b0:2f1:b893:6697 with SMTP id
 d9443c01a7336-2f5206a11e5mr2232895ad.22.1797413999036; Wed, 16 Dec 2026
 01:39:59 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117145522.1910636-1-stani@google.com> <20261117145522.1910636-8-stani@google.com>
 <DMXRYOOJPIXS.1DIGZP64RMRLW@gmail.com>
In-Reply-To: <DMXRYOOJPIXS.1DIGZP64RMRLW@gmail.com>
From: Stan Iliev <stani@google.com>
Date: Wed, 16 Dec 2026 04:39:47 -0500
X-Gm-Features: Aa3M54qlSj07sMOSVBR45rLizYNO1WAgu8ooARcXO0YPIzL-EOu0jfDRXrGF7tE
Message-ID: <CAMGmCKcrgigM83HpKFm2E=EO0V2Z5Ae2W-Sz-Q3Ok_wX-CYq7w@mail.gmail.com>
Subject: Re: [PATCH iwl-next 07/15] idpf: psp: add support for fips compliance status
To: Daniel Zahka <daniel.zahka@gmail.com>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>, 
	Przemek Kitszel <przemyslaw.kitszel@intel.com>, "David S. Miller" <davem@davemloft.net>, 
	Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
	Emil Tantilov <emil.s.tantilov@intel.com>, Sridhar Samudrala <sridhar.samudrala@intel.com>, 
	Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
	Alexander Lobakin <aleksander.lobakin@intel.com>, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue Nov 17, 2026 at 3:40 PM EST, Daniel Zahka wrote:
> You should think about exposing this with a netlink uapi instead of
> making userspace parse it from dmesg. Maybe PSP dev-get.
>
> I would also suggest moving this to a series after the PSP
> implementation. It doesn't make sense to have the PSP driver API
> implemented over the span of two separate series when stuff like this is
> in between.

Agreed on both. The patch is dropped from v2. I'll send it in a series
after the PSP support, reworked to report the status over netlink.

For the uapi I have PSP dev-get in mind too. The device returns the
CMVP certificate numbers of the modules which implement the crypto
offload (none if it isn't validated), and the list doesn't change while
the PSP device is registered. So a nested attribute of the dev
attribute set, filled from struct psp_dev_caps:

  -
    name: fips-certs
    type: nest
    nested-attributes: fips-certs
  ...
  -
    name: fips-certs
    attributes:
      -
        name: cmvp-cert
        type: u32
        multi-attr: true

absent for the devices which don't report their validation, an empty
nest for a device which reports that it isn't validated. It would show
up in dev-get and in the dev-add/dev-change notifications, without a
new op. Does that look reasonable, or would you prefer a plain boolean,
or a separate op?

Thanks,
Stan
