Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796424969;
	b=dDtrMHCBkXxc/xd3m569+wPbSXlSNdtsvTOn7iF10+xsqobZO/E47yB9guOU8qCdHCtl
	 qT6Uf1G10TOnEoOrze9izYRXe3e1vXNImcak5js8F5SZHBpoHlZyGXXooa+PAgt0iIVLd
	 jLtrabf/JLgHMPtqhea+3qHs+5zoQElivP9c8xcGIVdItWD8aJNSwz6F0GimrNPkSp4w6
	 A2SgZfwLmTLJsdWY+ieue9z8+KL5IYblTxyJQWLG27QIoWmf+ZwLfc+gJfTQ0IGumy4uu
	 CnQgFxsUwXrO4VY1z1z10RggYqpDuxjl437IhW+zKc2OwkxiTsjO2CzFA8an3P1RQcA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796424969;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
	b=yW8nwexCic3iiiN+5JexxGtXE8SuwM5fS2ePUVdrzHL6muaN0t8MsOmJAlXxBPNp9usA
	 dnKu78uSsyTKyBrEWrb1bKS2SOzmzBo5UIxdSISJv8g8qSLy48qcPtcrwdVEsIM7GVuCE
	 aoLLjI/SI4/Uk6Lm99gdYoYdkQ50tRZK1XhLZDrK6/0mCaE7EMysAq2Us/5njMLAgB6Nv
	 z51SRgXS5zGdYMix71DyhvUrNVfmVzG0uq5YTQCQ2xTp1pU+/CMIYBcOKGQEW76xu2Bzj
	 X11KcLk+naXWahHeh2X8XK7Dzbaks68Jdk0Nk4HSFazvSjzRjsd5rCyhAeCdm/fUXqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=crHUWgUo;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B4OaPL7z;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8C27606A32F
	for <netdev@vger.kernel.org>; Fri,  4 Dec 2026 22:56:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8C27606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=crHUWgUo;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=B4OaPL7z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796424967;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type;
	bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
	b=crHUWgUoz3iEUsVrr20YbwdAkqfhM05SRN5N9wh/LhJFlYkIlOoqbUvFcvoetqGDlVmsVi
	c+KUUxQHGM1tPvo8QXhuCSAyhlxS79xcP87EXBlN22LaJioWCQ9B1951QzWocDZVQo16jV
	tlnb6SF3wQzueo15bf46CyJn9tXOgqU=
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-512-yxqCSk5TNK-xz4M4-NAmEw-1; Fri, 4 Dec 2026 22:56:06 +0000
X-MC-Unique: yxqCSk5TNK-xz4M4-NAmEw-1
X-Mimecast-MFC-AGG-ID: yxqCSk5TNK-xz4M4-NAmEw_1796424965
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-387568f8f14so1389556eec.1
        for <netdev@vger.kernel.org>; Fri, 04 Dec 2026 14:56:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796424965; cv=none;
        d=google.com; s=arc-20260327;
        b=X+oFngr8lXTb1Pkkq/mnhvg7H6O2LlakvBO62G+3RTs9IrfyFKctlQvl6C3yV7AJnT
         jWUaS7PoSO7mhclcv8bgYMg+i4yt79ezYFtO8CbSxqIdWffbZpEMw1Z1gONhPqYLHOQ1
         zCW414PWKIKH5OfHIPrZuEKcnwQ5+OYlgZT5nF6cxNT24Y+0JktPITgGLsUlVyL0XrJ9
         BW38pRttBtFGVEGalhXRt3LO3oxu/gAmoKJ0Mugi3LfrBSeCk+WxZqleHbS91kFcp/JI
         z+JSNlnGgAqB0hcu5sd1i7JTkpjxSoVkBhDURW7A/G3tGXuhxbUvA1SywoJqSohdeYAj
         9rFQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        fh=lVVZcPXl24fogNiiHN56I4rN2MJ8Ue6ZADAZGjDjjWY=;
        b=DUvGwQX1Mf2yXSFvqItxReXyRmc5+AuEFQmlzv/VVF0VBmKnopzNSxH8Gs2FOG4zze
         DW/bXyTV0o+Hzzd+vQZ5YXguggrdQOHpjiYg884R1sqcSJJ0UflPSdAMhjDRTFKxqL+2
         lIUPGfaGiUcmhbDw0Nrk+MBmNiOc47AUufqSnektg5WWVB6OlbHCXw3qX2s9prFD47Jp
         LLw+jtyQzqDzGbCDKiLkuj6gdkJVBa7OsTuwvfZrcFXIHKVJe0T0NwzDciqO2VnDdHnk
         47FMFBNTL4sf0cGBDI+NnfIsv6xX86EUMU/xmWlaFQuN/AUxQkWWHZlcvWdfjpWivu3O
         5OLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796424965; x=1797029765; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        b=B4OaPL7zLIq0RtiwjbtzM6tQNLm52+GwsVqZQWEIkvzjwQWEinlzzcDQhvBQQw24u4
         NF8QinemSyeZLh+DKEEpzMTsovDNo2LLAcTLeM9gjRutVTn2aPdwMfurjKMD/eHl7Qon
         nE5cf5tTdXsM7a8n7sScUnRTPWscMxgbzxdJ+KwSOxSZNFUCUIQ+A1ui9SHFRxM5lJ6+
         ZzUeamqLN6BoUUwiW0iy4rlxtXXjSkOf78Cpf663IfL6/1XhbkWtOlAMfOpMeD935x2A
         lFxSsT0GIzI5q9v9MGUyFdn+spa/t1H8hCtDglvKSNlQSBilvLmPWtR6RTHfd/gXS5cB
         SdLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796424965; x=1797029765;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DFW0cOFGYn+O5mwJrguvKHK5h/M0BQogxcFDmd99hrY=;
        b=BcBKvJysgYqxnC3wi8nw6oNiAV6WvK6WW3XJ+2xI+wYWuwlZkMj6gwOILENjUzbnH/
         T3ue30mvyloxcBmBOLSjd71Gpertk0hIgAaEV5TWvFunKstSvwQVJdny5Bcl8++cHq8Q
         ACb4UnuDYAu3M3XX5zMVRe7oAWpwpzNOMpS7L28z6EOh/fFHW86+u+kzLEtjrnB4G4zp
         Hd+UMQIiigNn+IHaB/7gRenae5Gpa9PxbJMHhIOM3bmkI7qli8Hj9fttzczw9NiqTuL+
         9UnWqpY4bK6Qe7WIAmkWB9M/ezukK1A3lF74IUtmjtrvDLEhmz30OJyNgR69V5xWT6Ut
         8RPw==
X-Forwarded-Encrypted: i=1; AL+hErFoKw7r+RSxuZUXw8mzyPtpLlDDUrE+lQXH0qjuAt16F26tKEbhiA0gw56wiI09ndNzxi97MOw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYwvNGQ4+fFgp6PihPf/Zbn7Ms5xNP0f+0wNsydCoD/neKhpgk
	EiKNTFZHBCyQEpwhubgkzRwEEa8UwceFI3l8Qd9vAzP/bUbrvG2oCe9ew1KCFOjULqUu/CcI+g5
	TDcuD4tVglGZeydkPRvMWkLb4fPPelvfLGuyVPx+QrqvpXlZYjTgy3/nD4JjiClfpvaMeON+j3V
	ARXsP+agFkAAit+p7ud38DYWjr2Nn+WCOu
X-Gm-Gg: AZFdTZev+FoBsZEdQdVPyua++R94y0fYXvoItlmQMtBZr8mcQOa3WR6EchEWB6Fd7yi
	VLOEYgCEGKmfLoRlyCLOys099KH6veSZkrN8pCvRz4c4oq3rXTZBKnrn2b53G1DuCKqkMeZoZX6
	20VAjwdHjBy7bAwtbRBeIub2qUWr3jWuaVdNFucXLp2iMuIAgRdTTQ6XMIMdmyxUeUttmJ+gR6c
	3aXk7GI+O88+XOXX5Y=
X-Received: by 2002:a05:693c:42dc:b0:386:d2a2:135b with SMTP id 5a478bee46e88-387521c81c3mr2956448eec.39.1796424964857;
        Fri, 04 Dec 2026 14:56:04 -0800 (PST)
X-Received: by 2002:a05:693c:42dc:b0:386:d2a2:135b with SMTP id
 5a478bee46e88-387521c81c3mr2956426eec.39.1796424964392; Fri, 04 Dec 2026
 14:56:04 -0800 (PST)
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Thomas Walsh <thwalsh@redhat.com>
Date: Fri, 4 Dec 2026 17:55:52 -0500
X-Gm-Features: Aa3M54pdyc_2x0uSmKQVh_2jM5IbgbmJFmQxu-AkKLo7kZntcgljs0c9DhmBlQM
Message-ID: <CAD+aA83UT-jXQ+hS1VjrCd2-VLtfVt8iY8gQ2ZKewqmce2Nq+Q@mail.gmail.com>
Subject: Re: [PATCH nf v2 2/2] netfilter: br_netfilter: clear stale VLAN tag
 on refragmented packets
To: parri.andrea@gmail.com
Cc: bernhard.thaler@wvnet.at, bridge@lists.linux.dev, coreteam@netfilter.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, fw@strlen.de, 
	horms@kernel.org, idosch@nvidia.com, Jakub Kicinski <kuba@kernel.org>, 
	linux-kernel@vger.kernel.org, netdev@vger.kernel.org, 
	netfilter-devel@vger.kernel.org, Paolo Abeni <pabeni@redhat.com>, pablo@netfilter.org, 
	phil@nwl.cc, razor@blackwall.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hey all,

I wanted to provide further justification and testing feedback for this
patch.

This has been tested in an environment facing issues with packets > 1473
bytes.

Prior to this potential commit, when bridge-nf-call-iptables=1 and
net.bridge.bridge-nf-filter-vlan-tagged=1 are set, the first returning
fragment was untagged, while subsequent fragments contained an 802.1Q
tag.

Since the IPv4 fragments are forwarded through an untagged bridge port,
they must be transmitted without 802.1Q tags so the destination
namespace can successfully reassemble the packets.

This proposed commit solves that issue and we observed no issues during
testing with this change.

Tested-by: Thomas Walsh <thwalsh@redhat.com>
