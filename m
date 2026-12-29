Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798502724;
	b=aU27zVAWmEMymqrgY4lR5c2c3ZP5h5uHheDp5IYx8RrY/Nbp3qQ1sq+9DrFxcAMRkPI5
	 xp2wShj7hoc598qqTvdOUBZumOqg4bWkZgDKlJvqV0bOmFPS9zEak+hAukooH5Pkj27vd
	 9Upv0wYEqsGhqL1g6n3L/s1pKi+O5weEpHXH4L0xxkHuNL5TCeRkYrMwaYaZBHVvVEFuh
	 0MY+2SjL69cLZf1j9smjDNjVgaEeMQw9VQWW7lQ40Pqw0OFNL1o/Un1wI7JxguIY9eC51
	 bieJRDLqIag4OClMB1QGzrl3mkP/AurrMheSCB5fL+uENfwCEoJ+ETp4PZh6jTFr4Ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798502724;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KJwP46N42kCDWrQgae/tNVgMmoXaRrzqpi/nRnDFZcI=;
	b=EnRBEk0waNMNHroPgHxya0BmlB/wxRXNQ9AO5dFpfNqBnMyoJwGpe+phwVuUTbTL4XsF
	 MYq2JkecMAjbAnMmtAIDJnqBrsnR0xj8Nl8yPf5soatDb5CcrWdcoOJhDdpvZhCubuwD2
	 L6X9nbASwx55XX8me0lfVzmuiARMYWMN9JANO4V/qgEm8gSodILVntlNjLCzRSOZlgEWz
	 fj+puZZATiASMZrWQsEQISloQf44lVZi4v0LkLEX1BQS1FnaojKGcnwgqPn32K7ItvZ+E
	 7yyfqjEEKeE4z+CFgQoXGQEWCXZ3H3DPy4XkIpzhJKaVqI5MHMc49UEXls4hyJpQQmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWZP3XhY;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272BD606A330
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 00:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272BD606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WWZP3XhY
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdc09f8e68so51110645e9.1
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:05:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798502721; x=1799107521; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KJwP46N42kCDWrQgae/tNVgMmoXaRrzqpi/nRnDFZcI=;
        b=WWZP3XhYmPXF7XU7aV3m+IWGZtVvyOsD3pch3R2mPYlyxtH9PD4gB2+wKGFIdnwspd
         ZyAdRftNKrlp8rNQJhw9euuPFjnpt58uoG7YJG6S9o9+LTapZS0j8BYAuYgOMbokJLiF
         dRT362t+juWwWuY24TD7CDlg1+MR3RlwX51Z1q537yHmyyuOb8zwdYkK18+26TtUeM8F
         K1tFSZtFRDKUFrOMPWcx1G4X3eLgn5FVWz3el3kzOK8DTg1857UejqbzZcu/UbTNWEec
         pppGYmZt6na8QUbRdUk0M/aK3H+bRntiuYgwSALOfAQOIoem6cXQWmaBsV6lNvGNaTN6
         D8yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798502721; x=1799107521;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KJwP46N42kCDWrQgae/tNVgMmoXaRrzqpi/nRnDFZcI=;
        b=u+klcuD+eOYVIP4KrMjH1qNlahnwCi7CnbeN3dRQRY3LavRVnktVeBrSXbuYGTDrOE
         mouJA26pz1vHdpsV6XbEElIFqXqW/CGUPhwRiRsOCLHJJKFxYhzdmqYEOMb46vexkmZf
         5ocUSYnOVsNM8oizh6+oaAbR1fbX8HPbGuW11qVtqIy3HcA5O0/aaHI06qi7s91MO7NQ
         SxvwDsciW2eSUZyOgTFADR+LrbwwoDVKM20FUTu+NzLtYi8e8g5I18t6ckc/6z+f9Pgr
         xgaUm9uDI8v8GvnDKYxA9E12sEqBoNH6Ov5wWOqOzikhQQ6bJY+3g4m1M5vPvPx2CLJS
         49rw==
X-Forwarded-Encrypted: i=1; AL+hErELKNwdMomPGLYBfB0RlrTPCfSFO9MFSu39Cf5AQtx3R8OmnpijAkZ23u+PedDeAom/CT7XT+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEj78AXHfWgMGm3PFzV7m3UQSz8vCU3iXqirDoawOCAWg+Bvcw
	asZWtSIe/u3OXahu+vsP0I05aoFcqGXhEpRzhY7orK5es8JNP2FWnxVr
X-Gm-Gg: AZFdTZezQiLj0gfNLavifBUj5ZH5W9caVeiNfbAXNPn7CXNNHS4cfJd5W47Hrx9dDaV
	jvLya5KnsHRr6R7rO8x5tZofBjtn0c7+GOkxp3khzL8ZUJdpOg1MbrP/XgbFl9I2Nt7WdH3fcw1
	QYQk4dYmDiX+YIPo9X7MgP8d54H95ljDSr/sSM8K5sHzQjo0Iemka4Lp+XuiQAoZosP4MGUVSMP
	ql4TaZ5Sq/Kf3HrnVahQjAEdOSKgg74lz7++F6KWjIzsdPk01sK5cX7YF8oHXNwFj/iZWxtyHJp
	4ow/5rlQz2BM2jXreRmRsWc5xQpCblzOI2hMD5TNmviOhPTYcchhT/7ygpPBmBgCi8cNbTEwUtZ
	ylfcEhRRuna5ZV427KBXLOAncAPCvjkQjU+vmDRcTc92ej5iykSW+T8l52d/tpOOjMCjjnOpwQK
	Hv1xAlMrU/LnC71psymw7oki6DGyBoCvXyiu799Q/UmkwBK8eh0f7TQ92s6najwjCOkg6R3LpOb
	7b/4woi33moRND/Mud12KOEiodouvJoBcBKkF9FRLcDtgTCIYIorgUzu9F9Wq1rTqQidDyxMStV
	GUbgm6kcPxI22ixyjav2E01QoHcqSfyT5reh715EtyJ5rFO5xc+Q5+kCwY33q5Nw3qlLfSKASkY
	DRqXSgSAklm6JFTjKldrpAHWHqJOWfqFUyfmHZ/KwlEv6l2EwWLWO+fTG5hrb/wkj6ThR
X-Received: by 2002:a05:600c:45c3:b0:4bd:ab80:92f5 with SMTP id 5b1f17b1804b1-4bdcf8aa30bmr322599105e9.15.1798502721249;
        Mon, 28 Dec 2026 16:05:21 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46c0163sm510940235e9.3.2026.12.28.16.05.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:05:19 -0800 (PST)
From: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
To: David Howells <dhowells@redhat.com>,
	Jarkko Sakkinen <jarkko@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: Steve French <sfrench@us.ibm.com>,
	Jeff Layton <jlayton@kernel.org>,
	Wang Lei <wang840925@gmail.com>,
	Bryan Schumaker <bjschuma@netapp.com>,
	Benjamin Coddington <bcodding@hammerspace.com>,
	Thorsten Blum <blum@kernel.org>,
	Tim Bird <tim.bird@sony.com>,
	Yingjie Wang <x-professor@outlook.com>,
	keyrings@vger.kernel.org,
	linux-nfs@vger.kernel.org,
	netdev@vger.kernel.org,
	Titouan Ameline de Cadeville <titouan.ameline@gmail.com>,
	BINAND Nicolas <nibi8z@proton.me>
Subject: [PATCH 1/2] keys, dns: reject dns_resolver keys not requested by the kernel
Date: Tue, 29 Dec 2026 01:03:09 +0100
Message-ID: <20261229000331.333645-1-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

dns_query() requests dns_resolver keys while using the private
dns_resolver_cache credentials, and the actual lookup is performed by
/sbin/request-key, invoked via call_usermodehelper().  That helper always
runs from a kernel worker thread, so it executes with init_nsproxy: the
initial network namespace, regardless of which namespace the original
caller is confined to.

request_key(2) and add_key(2) let any unprivileged process create a key
of this type directly, with an attacker-chosen description, since no
->vet_description() or ->request_key() hook restricts it.  The key type
is marked KEY_TYPE_NET_DOMAIN, but that flag only scopes key lookup and
caching per namespace; it does not confine the upcall itself.

The combination lets a process that was placed in a network namespace of
its own (CLONE_NEWNET, obtainable by an unprivileged user together with
CLONE_NEWUSER) with no network devices of any kind, and which therefore
cannot originate any traffic in its own namespace, still have the kernel
perform the resolution helper in the initial namespace and read the
result back through keyctl(KEYCTL_READ).  This defeats the isolation
such a namespace is meant to provide, and can be used as a channel out
of an otherwise network-less sandbox.

Add a ->vet_description() hook that only accepts creation under
dns_resolver_cache, as was done for cifs.spnego by commit 3da1fdf4efbc
("smb: client: reject userspace cifs.spnego descriptions").

This is visible to userspace: request_key(2) and add_key(2) can no longer
create dns_resolver keys, even with CAP_SYS_ADMIN, and fail with EPERM.
That includes testing a request-key.conf rule by hand with keyctl.

Fixes: 1a4240f4764a ("DNS: Separate out CIFS DNS Resolver code")
Reported-by: BINAND Nicolas <nibi8z@proton.me>
---
 net/dns_resolver/dns_key.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/dns_resolver/dns_key.c b/net/dns_resolver/dns_key.c
index c12bf47d6363..68def1b7596e 100644
--- a/net/dns_resolver/dns_key.c
+++ b/net/dns_resolver/dns_key.c
@@ -14,6 +14,7 @@
 #include <linux/slab.h>
 #include <linux/string.h>
 #include <linux/kernel.h>
+#include <linux/cred.h>
 #include <linux/keyctl.h>
 #include <linux/err.h>
 #include <linux/seq_file.h>
@@ -34,6 +35,13 @@ const struct cred *dns_resolver_cache;
 
 #define	DNS_ERRORNO_OPTION	"dnserror"
 
+static int dns_resolver_vet_description(const char *description)
+{
+	if (current_cred() != dns_resolver_cache)
+		return -EPERM;
+	return 0;
+}
+
 /*
  * Preparse instantiation data for a dns_resolver key.
  *
@@ -309,6 +317,7 @@ static long dns_resolver_read(const struct key *key,
 struct key_type key_type_dns_resolver = {
 	.name		= "dns_resolver",
 	.flags		= KEY_TYPE_NET_DOMAIN | KEY_TYPE_INSTANT_REAP,
+	.vet_description = dns_resolver_vet_description,
 	.preparse	= dns_resolver_preparse,
 	.free_preparse	= dns_resolver_free_preparse,
 	.instantiate	= generic_key_instantiate,
-- 
2.51.2

