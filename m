Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795948566;
	b=NTP2G4h0AsuvJzpJN+ckAG1aLTSIi4q+oJbgK41+/TjN2ihgZCKW2L5kIeCTeNuNIz5O
	 mviUoGIIeNPw4PDGjYvYnJMZJs2PR+MZrtNCozDA0Nbpn4QfBNG78H/wHRboK0JxFBPD3
	 gHKR5ijAJbg/wKed8+9btxbMuEMtYjMZ8qFhCNnAuL5mPMZxtvHpdu5ySP4VlWnqIkdXA
	 SuUPECo1nXMkfF8gSHJRIt3WbB+imXw4Ln9+HKVQGCFlnOTk684OhBp/uWdnHej01ym6p
	 XaTiqjw4pvuz/r25j7drmUOzcmVGQa+7IkMeytS0qqf8R84S158pqoEED8ph/2+dCHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795948566;
	h=DMARC-Filter:DKIM-Signature:Received:Received:X-Gm-Message-State:
	 X-Received:MIME-Version:From:Date:X-Gmail-Original-Message-ID:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:X-ZohoMailClient;
	bh=ahscKdqwt+G6erQVcvWGg7TBYkRqgC8kvglHhQP5xHc=;
	b=2zvEiMi1SjKA/jGnWCES638q9r42msUTe71RO6J+P++alGjYUVY6C5fEe5SrGNI1jIv1
	 WKpublZFL7Bzcjok37Fei366fpHqmmpJxmscJKVmPly24VwGxeexutE1v9E2RU49GpAOa
	 Kxt+XMEtw2C6Ajbg+M+wWBceMswIWPZLK+2+fY0HJIVB7649ae/F//alHwyM4749FmyK7
	 KUkiGs1n4EUUJSPhdvuD1e9ntze0yRMSYXS8cy30Vp7gtncZUC8E0KaEB5EVKTaWbwbVx
	 5qK9eD1XDaqLpX+ElxsihcbKgvopLs6RBbcFmvzDA5v9UEeU4R7p9/5WNHXlq9/byRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gladysz.info;
	spf=pass smtp.mailfrom=gladysz.info;
	dkim=pass header.d=gladysz.info header.i=@gladysz.info header.a=rsa-sha256 header.s=zmail header.b=LoSCwfez;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
Received: from sender-op-o13.zoho.eu (sender-op-o13.zoho.eu [136.143.169.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AE32606A31C
	for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 10:36:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AE32606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gladysz.info
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gladysz.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=gladysz.info header.i=@gladysz.info header.a=rsa-sha256 header.s=zmail header.b=LoSCwfez
ARC-Seal: i=1; a=rsa-sha256; t=1795948556; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=ZA4MPMrH3HHeH4Y9/EdwS43TTnHABcFB+M49Ocs2KiXCaoX3Rt2RiBVHtkCHR3qPhdSu0/Rbt3sVhF4dGm1a6O7VisHJXHhPSzCzPgjFa6xtUah+GkUor70E72UgCgGsDqFXHc47uLYdVUNrdWNsQtDkSPnyU+Br1ykJVedpNuA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1795948556; h=Content-Type:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To:Cc; 
	bh=ahscKdqwt+G6erQVcvWGg7TBYkRqgC8kvglHhQP5xHc=; 
	b=V+yBjje6siCE7iqHd8ZrsS1TGjSFQtoXB9TifepW35Rc4t5Vtz+abdiRVln1ZiL+J70dnydiLUw/kGh9tO/+fBxkA6eCEE49vSUZe/aMrFiN+5ZixG0hpjl1/7gD9t9XfNcVxa1RIqFEFkMgeEBdQ9jHedFyNnIcstMJWf/RP6A=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=gladysz.info;
	spf=pass  smtp.mailfrom=info@gladysz.info;
	dmarc=pass header.from=<info@gladysz.info>
DKIM-Signature: a=rsa-sha256; b=LoSCwfezzSngYRQJb/YzkRLXS8TW2x5C2/4PYro0HxzqNXvMtKc6umfTPRox4DtT5g9vBdWzN8kybvo6b+hdS1C/Yf7VzlWsG8DimBQ1flM7mcbN4VBKn/78o09uJlx2uM8CFu00w4XyttLMDsLm3idNB+amgMoYK2bkg0BjNFw=; c=relaxed/relaxed; s=zmail; d=gladysz.info; v=1; bh=ahscKdqwt+G6erQVcvWGg7TBYkRqgC8kvglHhQP5xHc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1795948553584221.95088718558486;
	Sun, 29 Nov 2026 11:35:53 +0100 (CET)
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cded697ba49so720891a12.1
        for <netdev@vger.kernel.org>; Sun, 29 Nov 2026 02:35:53 -0800 (PST)
X-Gm-Message-State: APuU4Z/tFgdHG9MY0csdMazygtP+ug9bmM0UBc7ZNt12MIzaLofhfkFN
	ZS1ap1Fu7E2bS7D1+cJqo/DNdKeYqf94eHix0lKthncP+ssfOiBEvG1HU78yuAQS1eZQYxhBSlK
	JlwnyJpqkLuNL7GF3mpdqdLJWi6oo2Fg=
X-Received: by 2002:a17:90a:d2cf:b0:3aa:f2c4:12e9 with SMTP id
 98e67ed59e1d1-3b41c7c22b4mr27143382a91.3.1795948551835; Sun, 29 Nov 2026
 02:35:51 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?xYF1a2FzeiBHxYJhZHlzeg==?= <info@gladysz.info>
Date: Sun, 29 Nov 2026 10:35:35 +0000
X-Gmail-Original-Message-ID: <CAHZ=e70F1S3Mn-cV3=GSpFP3qzB_QZAZBZmghmy_gqnVrOCm6Q@mail.gmail.com>
X-Gm-Features: Aa3M54orKrXZbbm6SxMHQlvufvTncwCrWDNSDsJ0YDLlvvnK8R7_rP6wZzIjcCU
Message-ID: <CAHZ=e70F1S3Mn-cV3=GSpFP3qzB_QZAZBZmghmy_gqnVrOCm6Q@mail.gmail.com>
Subject: Re: [PATCH iwl-net v2] igc: Disable PTM after the last device reset
 on remove
To: netdev@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-ZohoMailClient: External

Hello Yifan,

I observed the same PTM request and containment sequence on an Intel
I226-V [8086:125c] rev 04 on a BKHD C246-NAS-ITX motherboard during
PCI passthrough to an OPNsense VM.

On 7.3.6-1-pve, as igc released the NIC at 04:00.0, root port 00:1c.0
logged an Unsupported Request and triggered DPC (status 0x1f01). The
TLP header was:

    0x34000000 0x04000052 0x00000000 0x00000000

This identifies a PTM request (0x52) from 04:00.0. About 14 ms later,
vfio-pci attempted to reset the NIC and found its PCI configuration
space inaccessible. The first VM start failed. On retry, the VM
started, but the guest driver failed to attach igc0.

Booting back into 7.0.14-30-pve restored passthrough and the 2.5 Gb/s
WAN link with the same hardware and VM configuration. I have not
tested v2 on this board.

Host and guest logs:
https://forum.proxmox.com/posts/877102/

Is v2 queued for mainline? Once merged, could you nominate the fix for
the 7.3.y stable series?

Kind regards,
Lukasz
