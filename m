Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425780;
	b=DcMCFiR+7EV/5fc68rjR8rZSjZTcRuvVyAfOkNlxKbeBQ9qedZ5u6bLZmGmjCTgr2HB9
	 MxY3sel/D4APPA/VKUmT3rpwAWWoIxOZLK8SWJVKrHemb4urrkcDK+TL2AMPrAlrvfe9V
	 jJ7HAi4Gi9k0QsqsrtucfFZROqnDl7V2MLJJgQrKyicbTJbRtJrer9RXQ0AqLpV8KWM4J
	 TdleS+KOPl31RV4qq/M6R8m2b9x1Db2unTnLgB3OA+/Ce1TjkTHQ4IPzF/VMWFs9gHq1z
	 nOkcNDBwwb3qkmN46aB7Jat5QNALYkieLuZ+0GIcACybnl4uJBzcBWV+nW/etC8Flkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=w4jf0EtzpVFoEqz0GfIDO9GZEWVVpHMeWNpZ8ggEBkQ=;
	b=FykBerd6VTNprpaMXjhnEtOtX0Nffgx6d9AAuS8GXFfv3y+0YpUYzOW1d2Wnf+qOx6f3
	 8L7PhOyxcMm65q3OVtdltlo9f0yhqxyCFBVor2aRDxtjhNpncqeS8FWTHstrwFR88Z0RS
	 zbMlcNYzWJNlPTJa1vffpGl9g3fP10/FTjM19kNk7muA+I0Ni4x1+lc+0hxuhp+nBm1OG
	 +QtsblSV8fHLaNfWI1a0TS8KEhkCOBiWBM0js7JDhwnYT4KwOAxoc884+9qXNKH7n+VeO
	 ccSlZghireLQPW2EW0qVJlU6WKnCEBdB8aXGxKsyhFmNO/+HeeD0aEDWfngUYnZn1oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04OrAGaJ;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20B3D606A321
	for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 12:56:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20B3D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=04OrAGaJ
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so1606921f8f.1
        for <netdev@vger.kernel.org>; Wed, 16 Dec 2026 04:56:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797425778; x=1798030578; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w4jf0EtzpVFoEqz0GfIDO9GZEWVVpHMeWNpZ8ggEBkQ=;
        b=04OrAGaJZ4So+527/aWR/TC5jRT7KYK6/2+PtcJzft2UKqSen/d8c6s4dKPetdqYn9
         gXurRE5c4dwidvUhdpApgbuBSvb8HDIXD5MRA7Jhq/wCQIXOWXe/j7P0YN8CGwn0pTkb
         X8pn6V4I8Hs7ddwMP4ziVLJvcaxMDAi1u89NK3FfaSxJoxMxhgOglXaQdeNXg75ceNXl
         rUGJA7r5V25C5TBFe8uZBbIaGAar0VmajRNRRptGR2XjCpLj0VrNEWmWY+TIvaLNn99O
         avKGT5r2fP3x1wSWaWYdhLc7+AfpxArMwal5EGcbv1sHntNBWLUAl6jA8xQnk09b5UZl
         OVOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425778; x=1798030578;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=w4jf0EtzpVFoEqz0GfIDO9GZEWVVpHMeWNpZ8ggEBkQ=;
        b=UPsS60n4WSIy1NdXyzLcIRpCDKcjimA9+acS4iNxnt08ffzoDKXbKW6DcQIcJU2LA9
         Yo2JvBOYUqRCOKiEqv66j9pJj/OdBRGjIiJftTDChbYAjekLrMExPtMUTqftIolkDF/7
         Hznj6RmozBfV0lekgzvsY7fgSu+Fqo+VUxQerf69WWA2cQxy2PfohI8u65vg0n3944PD
         eLlNnaFe2YWPE0edegYViVHIYeeLqufM2Wl/ysGyRTPJSPtSITVfw7L9fQJZRzli5n5Y
         32ynRKo665VX8fnZdLaWBrAxP963yYpkA1X1g3KACpFl7tYty5XRj8MN4HZ2QZVqwtoi
         QATA==
X-Gm-Message-State: AB4q+uHyBJKwOUMX+z2oS1R/96TNQeuMh50vAnACrgTmLyvBLp0C+1MW
	p1fvz8ag8sqyVvCmf4HwZfTtSVcF7QfvetH78cYVLRCxYqbF1GUNIeHx
X-Gm-Gg: AZFdTZf9CkkfWQiLk3uIbi2hXlSwIbMu9iSJuHCk7DnxqqAib98w/yJK8kVZhzQW5bS
	AvhPIDNl3KRwrXZe9HK+pKgI5247+SdSmDP6XfpVtpfvUp7mXwirgbANwqZwxBZv6Pjdn045Gjy
	wL7k3ReeDTlbKq0WMoTJA/V2o9h9dyX4czPGkjRvBVn5c1h+4DCwQd05i9K0HNkFwu1joJKFAep
	MXabReZ/BN6OXkeI2iIzN0EF0J79sMvKOXMGdO9/GaOgadb8If2zUEYGUJA9xoRHZeNbFIwRujF
	FkWNzbWvdMHPdZy2ALOHT67+WYKGwuQ0KZwNZdgfAv8WLt1BiSrsbHrI3NtJ+bgW0XbrmMQIoE6
	k4HGOq+HvamEuYRbY9svLx2jttXsOdAcPnVhPw5Ab/WkcsHELg57HMS7rq+rXn61GO2dhY1OZ7s
	yTMpGE6+tKWM6q3qVm0hV680fKK6YDvk15swNZfs14L/I9GS9+WNaY/35GLLzpqzjFjzJ3WW1ve
	kEjoKTR54DHTm3dXi+t6zx/24kIf2JgueKuFNoqCc4r/GQHKTy2iOEBmISCtbfz71ysevp1KodB
	Nmb3bXG2jNOF/F3pUvIWKKSTJ0Uwbc44Fuj+VI7ujQ+fM8Nvju5109OFWjYEmnneB3zkqKu507F
	J9Cz4Rl5D7IGX/4cYDJtuUCVNYajShdYWh6U=
X-Received: by 2002:a05:6000:268a:b0:4a6:c5f4:cdf7 with SMTP id ffacd0b85a97d-4ea7ad5ec45mr4110093f8f.5.1797425778370;
        Wed, 16 Dec 2026 04:56:18 -0800 (PST)
Received: from linux.home (83.8.136.88.ipv4.supernova.orange.pl. [83.8.136.88])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eb41f07ccdsm1206338f8f.3.2026.12.16.04.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:56:18 -0800 (PST)
From: =?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <zajec5@gmail.com>
To: "David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Jonas Gorski <jonas.gorski@gmail.com>
Cc: netdev@vger.kernel.org,
	Rosen Penev <rosenp@gmail.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>
Subject: [PATCH net-next V6] net: dsa: b53: prefer CPU port 8 when available
Date: Wed, 16 Dec 2026 13:56:15 +0100
Message-ID: <20261216125615.11734-1-zajec5@gmail.com>
X-Mailer: git-send-email 2.51.0
X-Mailing-List: netdev@vger.kernel.org
List-Id: <netdev.vger.kernel.org>
List-Post: <mailto:netdev@vger.kernel.org>
List-Help: <mailto:netdev+help@vger.kernel.org>
List-Subscribe: <mailto:netdev+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:netdev+unsubscribe@vger.kernel.org>
List-Owner: <mailto:netdev+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Rafał Miłecki <rafal@milecki.pl>

Port 8 allows using all switch features as in opposite to port 5 (& 7).

This change may affect devices with multiple Ethernet interfaces &
multiple CPU ports enabled (like some Northstars). In general, network
setup refers to non-CPU switch ports (e.g. "wan", "lan1", "lan2").
Setup may need adjusting if it refers CPU-connected Ethernet interface
directly (e.g. switching from eth1 to eth0 may be needed).

Signed-off-by: Rafał Miłecki <rafal@milecki.pl>
---
Note: I don't use / test dual IMP setup. It's not in a scope of this
patch. It's just mentioned in a comment to help understanding a design.

V6: Update commit body message & code comment
V5: Prefer port 8 for all devices except BCM5325/5365 (not just Northstar)
V4: Add check for NULL pointer

 drivers/net/dsa/b53/b53_common.c | 28 ++++++++++++++++++++++++++++
 1 file changed, 28 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..671eceebc0af 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -758,6 +758,33 @@ void b53_disable_port(struct dsa_switch *ds, int port)
 }
 EXPORT_SYMBOL(b53_disable_port);
 
+static struct dsa_port *b53_preferred_default_local_cpu_port(struct dsa_switch *ds)
+{
+	struct b53_device *dev = ds->priv;
+	struct dsa_port *cpu_dp;
+
+	/* BCM5325/5365 only have CPU port 5 (port 8 is an alias) */
+	if (is5325(dev) || is5365(dev))
+		return NULL;
+
+	/*
+	 * Most devices have 2 CPU ports: 5 (IMP1) and 8 (IMP0). Northstar has
+	 * also CPU port 7. Those ports can be connected to separate Ethernet
+	 * controllers. This design allows e.g. dual IMP setups where WAN
+	 * traffic goes to port 5 and LAN traffic goes to port 8.
+	 *
+	 * Port 8 (IMP0) is the fully featured CPU port. Prefer it if available.
+	 *
+	 * Other ports (5, 7) support Broadcom header but don't support features
+	 * that rely on trapping to CPU (e.g. EAP, STP).
+	 */
+	cpu_dp = dsa_to_port(ds, B53_CPU_PORT);
+	if (cpu_dp && dsa_port_is_cpu(cpu_dp))
+		return cpu_dp;
+
+	return NULL;
+}
+
 void b53_brcm_hdr_setup(struct dsa_switch *ds, int port)
 {
 	struct b53_device *dev = ds->priv;
@@ -2903,6 +2930,7 @@ static const struct dsa_switch_ops b53_switch_ops = {
 	.port_setup		= b53_setup_port,
 	.port_enable		= b53_enable_port,
 	.port_disable		= b53_disable_port,
+	.preferred_default_local_cpu_port = b53_preferred_default_local_cpu_port,
 	.support_eee		= b53_support_eee,
 	.set_mac_eee		= b53_set_mac_eee,
 	.set_ageing_time	= b53_set_ageing_time,
-- 
2.51.0

