Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798503419;
	b=z236Y/xZ8sV//FfLdHr+UXTGfW9EkEMikBffqOv9munkYHw4KN4P7a3K6oKx4x7UivH2
	 oyO38V5q/6FpwSW7bI0AGQf+C7hWTsrjj7grbkjWDF/8IDtyaht3g8SlOxkuDxHv130Fu
	 n3DHTRPC+I4dnnDmMLrp0fdKCl+G5CxU+fcAAoK/FIWOdPrhoNtHeDPOZK3Y9yoMZTNty
	 UZ53Vbwf9FYEOymkk1IYLwn7MlSOwp1Un1WCgcI1CbN7QWTgNXzive+UQCF2jLoi2vQD4
	 sT2MMIpHg4U1tTfS5GNqpHD1n3APlby+2IHk0cBWUgJ07sfcXrgntGhIL6w+jUkD9Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798503419;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jtLonIYeeh7PX2GYi5utvVhGDbx+7tb9tCOidF3bmlQ=;
	b=ZnIEYWAKJmNj15tPNWkQg2AcLDDStK2zfEVd9oiyluK2lL4kXUo3OA5umjpnbO7O5ilN
	 ehed3LxSApLqSNMrw/cJ19kfbfuuGDJqoCe4/7StUCRFgd45rW3iBvQEAMMjHLnvvgp0U
	 NkAgUO/8YBrEecS2x6UwY3caCdogReaLnqQqIdHOWaZHkk9UkRhn08x7zQIdGFYj351gY
	 +0zJLD+LovRQj9VDmE0ZXreu5kEwHthyA5jyuZYk6nqwdkhXd/BW1EjEokbYXBiLmXAuC
	 MCWw1oCCdu4cpirAibEgnU9AfydGU37qxjkHIGniblKqqivKxHkHWjO8o6inVAiNMNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuaVSLoR;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 927AF606A682
	for <netdev@vger.kernel.org>; Tue, 29 Dec 2026 00:16:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 927AF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuaVSLoR
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4f16f23042fso534474f8f.0
        for <netdev@vger.kernel.org>; Mon, 28 Dec 2026 16:16:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798503417; x=1799108217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jtLonIYeeh7PX2GYi5utvVhGDbx+7tb9tCOidF3bmlQ=;
        b=UuaVSLoRG4ji+HCKEf02ppugSvRsvOWFGxs46P/krDKUajMtojHqB2SLdRPVxm119s
         KxuioHdZZKtoqPOvWbggdR5YwMgqE83IOVZCCIz1ojQWiuALJSwOBo5q1Fhccjvc3/C0
         dhTjUS9vOmpo+XWK6in1G8wfmfsyffUVlMOCtv3Y4wkAnoC8s2u6Wwin4UKLM9gMbAMC
         0+c5PedUY2o31y66JIz/dDEF8OWFiioOrn8O08qORDRCqVTsotzFvl3MMtZBb8EF+r61
         S0Oyz+Yc/cAgoJkEingHJgXDCCr1HHmkWwYg/k180xaoilNY1eRqrjVHpxzNyONHl1Eg
         fg/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798503417; x=1799108217;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jtLonIYeeh7PX2GYi5utvVhGDbx+7tb9tCOidF3bmlQ=;
        b=iaZRkb11yfZ1kBJlJsb+BL8MTXdJyAJO6IULx51IdtQsyMvNZJC+jE4iXzr50SqH6E
         R8XI2WcB+jfqrrzr22vbZn95ZEgLeRK7akA6fDMqosh50ZTRC5DkllcUcqhzDAB+KTu9
         wdGHZ9oLS/QGgknldlKnfp7QzNvV1Vv9EuG2yy+o+4XDVYlHLeliEVXXN6scAD7ju3CC
         id7TZBUtm5+GSUujjY6i4mWL9JAR/924DmWF4x7IPLt5RGA3o1HpCWS9xmcoXmU6Q/tM
         zrrov5SooFHSamdX7xgzxvB49MJduqNQFpex+Hmdjs3y9OCkPsdPTFnLNeEErcy1Kh//
         sMnw==
X-Forwarded-Encrypted: i=1; AL+hErFTvb2ddzqV+6drG6FimESYInQoXN5LyV33fS7GHyUqIdLCmTLIIbHM/gN50W/2lrJz3+nhCRY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiQwzdA66+QL2CP6qEPbWy+zbEvA5L2PCl0nShJU4bhO+6W9bo
	AC8yA0L+lqpSBxXDUtkoOTO1EWaw/Ndp6ISMOZ5X6zdC+xf+BjcipGU0
X-Gm-Gg: AZFdTZcfRcxFy92uCvz2T4XJRx+2ZsdLGfC70gBz/1gCtDtWO+Avn0HPPRCFQl2W5iZ
	IUhwHvBJit1bUqHkUpHgxiU+dsqRo9crk9+UiglIziN54vF9D2/LM/LYcUAMmGpp9IX5UIgRxF5
	EkYSAtEnEdhoJqSy/EPGlpvhXh36W6xZnF7WtvleBhXwObK5oJzWDPhe66fmJUKihtERUcoxN5D
	HdBgK+/JL1k0y5Vh++6+dgpD3qJsRgVSHfuzXlysFk+y78lB1oFUcv7Jln0nQdg/+6M7+11ZH6d
	pT0BZhz8tvEc7LICq/rS8GvqzWXM4kR9pheJq8C3jiAe0Q5cdHKrZewTQVXb647Ql7Nj0fkJCqq
	rVVCo9MZnfP+Cohj9rHeCgBCA8E9dHwXPgzMU+1PvuwHROsLm+UPYKDxi1OHw2sk7uY5G8CTS0v
	izdzwFhHPFDHguyCtw8JHOE1Va3KJ3VthxkD11KasMjBhjg/b8jM9TDROSEraW67ZKJ1D5mj154
	Hu8fNV1+qjzdZBc4sLhLUYkI+KylMtQFKu38U7snGUVMhI9z9ZvnPwJhI5W/EkaEQxpie2AxHxe
	hRjxY4YKgimijDoPCKEdCjUeodmdUFurVg8zgoIgLcNuYpnW+FlStEikSFUltVdmrlYkcIg8jpY
	Qgc2pu136BznFSRlfZ7Oueiy5zoX1VAhiEjAkHlVEe8n56w==
X-Received: by 2002:a5d:5c81:0:b0:4f1:515f:9a24 with SMTP id ffacd0b85a97d-4f1515f9cb7mr19038893f8f.50.1798503417384;
        Mon, 28 Dec 2026 16:16:57 -0800 (PST)
Received: from nixos ([2a0d:e487:147e:96aa:d701:3718:7108:e89d])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f15dfa20e7sm21211580f8f.4.2026.12.28.16.16.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 16:16:55 -0800 (PST)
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
Subject: [PATCH v2 1/2] keys, dns: reject dns_resolver keys not requested by the kernel
Date: Tue, 29 Dec 2026 01:16:37 +0100
Message-ID: <20261229001646.338502-1-titouan.ameline@gmail.com>
X-Mailer: git-send-email 2.51.2
In-Reply-To: <20261229000331.333645-1-titouan.ameline@gmail.com>
References: <20261229000331.333645-1-titouan.ameline@gmail.com>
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
Signed-off-by: Titouan Ameline de Cadeville <titouan.ameline@gmail.com>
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

