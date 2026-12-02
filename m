Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207705;
	b=tVKm0HK7hNqH1Wmdxb862OJS9ALMJJn9NNBuqQ2E3Xpx9hB+V1O4+wdRky/HtjhRXdAK
	 m68s9ue+t12cD8CbR4rChYNW8Z3T7mDSP5CnPU9MqddySha8Vy+JMc4A9fxzvonfNOesO
	 WyGRDXNYYVqSCFYwQqz4Lo6prX1bHTC1EzLiZItVsy9YUm7q2PDQ/5DiI3YP/jT1ODK9U
	 +UgWQ23ILxtfiS274HFb1Vl/bRhaslVEmw81U8AYhps8eLlo3ajvUOc85HvOl8ohb36us
	 5It7pjVObBbRJC5NUuxSJQM7lz7EwVaV8dFu+JX1sX6VQZrOHekd5zdO0V7RSdNmdBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207705;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iljU69AZT7bDkzUhZ2ArRINz4zrNxZb9F8y4Rk+798M=;
	b=iosP7KPW4ZHqCyVvO1MClkj8KaFbvKTtGXJNVo4q6n47tW0B9vZP2Pc7IBJlKi34+DY7
	 ILHn1tsIgYbpiRIJT+7s8nSmUqEcvLaFdhQPk/qGv7kGcESIrtN5VTlxSS6PXW7o1cy7w
	 GZUe7qzhSnQecltegHTsBEtT/LXHNI0ztS2F9B0AxOpv2fmbZmURAAhB3W8h33WMnfjHf
	 NW37FZa+/Mtml/0BBPVJKd/jeH2UqCwI+Df2KdlxMBFdH1ojga9sGOtAykUwMoJjNUodO
	 9Dkr+sOTewLhTYa1Qy/diQkKaDnVQ+6lXsflt3MAL5YGOfwREx0JwXVzAupcX6LiQxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmBT14ed;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70715606A32C
	for <netdev@vger.kernel.org>; Wed,  2 Dec 2026 10:35:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70715606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZmBT14ed
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb69f5b161so85412855e9.0
        for <netdev@vger.kernel.org>; Wed, 02 Dec 2026 02:35:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796207704; x=1796812504; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iljU69AZT7bDkzUhZ2ArRINz4zrNxZb9F8y4Rk+798M=;
        b=ZmBT14edUjiAiubvwa8zcnB10ho3IjRAheu7J1zbeZJemSbYIqORu6piin3WJoY92f
         cbM511N+qoGC2AQoebQJf5kUYL+TYC2y+rRA8KRlh2Nk15J64Rl7s9kPaGNtxL6+980Z
         bH/oiQnOVxzcfkn9gOqXO+HodNFepCsvJ7qs7mXJXwcR7Ey8aJuRAeGM4cTFIQN1XfKO
         UhBfy40mg9c5GlqTjmFJzvboNkfnYS/9MBzLb/QfHmoItuS/AefYGQKS6tgk0UtPt7xf
         9p2A510ocp6lhD+IcpptOEU1CMYul11sOTv2oeKd40ZI0WOslJ3sccVz9eqKBX3XRsF6
         sTRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207704; x=1796812504;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iljU69AZT7bDkzUhZ2ArRINz4zrNxZb9F8y4Rk+798M=;
        b=guBYJpmYmJREYn2ZzSEx0Vh4osW+m5r+RA+NzaYwRZ3FGQyryMrmvnYFa4E8lcmvkE
         MwBFTSunk06/rFrR+uhuc/v1dezv5f5eCMlvU1e7CevrOmSHDENjbbx7MmqrDwUcPzIM
         0Bb1B2TWkxTHlgdh+Bs9Al8VukcllDaCQdtxu4bEsL4Nw4YUOC6FoDcyeKyY4sFi+A97
         l802kMI/nqZUd7YAWtBGL90ZkOtFS7o0qnwWbHF+Ry4+QwmfEvBGVMlXyThzD+kM3X37
         FMnDbTFzOXCx3eggWLikHHNJ+VmJR6KujVQKxv07dP+9YG+F575r0jkRaYk9S+EGVrbA
         rFgw==
X-Gm-Message-State: APuU4Z8IhLPDDk7JoGvaUT10crjod4tWuRENJO71ZBTEupcf3qoTzKaj
	lLIOArzPru7z9dnn8fMGsavPxTockyZ9zHK/IpZutBP32xdFwHbPreMp
X-Gm-Gg: AZFdTZear+qXUz+noXysxfZYi56wnycaLPeLoUSMcGSvemWn9k2h2KGYFI9z5sP0Vly
	phDvzcDGfd3nv+3FC1oREhFXmhwwQl6IHBtt1yDxDEWpU9xhPKUCNaqseU7mU5iFCj3lTqo09uN
	xSidWf7zxRUYOQ/fk5wlhg4xctsyv13hpvmxI/HivKBQeTuGy+oADtWohXCbKnsQCQDaJ1QYZ0F
	skeRDWCb1eVzzJwoRqrP0OcesaaYby6HveX3EmRsRui5NnehaF206ClX2TZhM6wJqURJawDOfN0
	jfsycYIh9+V+3FAMUBYYQegQazL6NLLtNA0+IVOehvTrC3qBO3rmbZTucZjqE9a8b08LdwKL4pr
	FlPC3k9YBp7gvKTAY5osFHmZRaz8y4TGVhgRUbYggXd8cElXi1fg9BnXiK7caP8cPL0lE1LNnm8
	t1WL5EuVmOx0axl+k6PKVww7zV5FIhXK01KM+8X4n2vwlcojBGW8sdLNsOykvKis2XvaQNIcncg
	HZr/KYx3z1EvIVCfvGb23xRXSB2ofMQ9OPYQIkyw36htXBZQtCig6jHiniiBqGXyVg1YemeDEkf
	eUA8zZRPN6e6LnbSKc4k9DiM9RifyelNszNumJWe0SpHTkDFiceUklME+CFDBZDL4C9kXmOUEwd
	IPa6x2G32jcwu
X-Received: by 2002:a05:600c:1da9:b0:4b1:2026:6b41 with SMTP id 5b1f17b1804b1-4bb88819294mr815105615e9.30.1796207703955;
        Wed, 02 Dec 2026 02:35:03 -0800 (PST)
Received: from linux.home (83.8.143.7.ipv4.supernova.orange.pl. [83.8.143.7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1135439245e9.14.2026.12.02.02.35.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:35:03 -0800 (PST)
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
Subject: [PATCH net-next V4] net: dsa: b53: prefer CPU port 8 for Northstar devices
Date: Wed,  2 Dec 2026 11:34:50 +0100
Message-ID: <20261202103450.24657-1-zajec5@gmail.com>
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

Port 8 allows using all switch features as in opposite to ports 5 and 7.

Signed-off-by: Rafał Miłecki <rafal@milecki.pl>
---
V4: Add check for NULL pointer

 drivers/net/dsa/b53/b53_common.c | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index ee2d27732c0c..53625090131e 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -758,6 +758,32 @@ void b53_disable_port(struct dsa_switch *ds, int port)
 }
 EXPORT_SYMBOL(b53_disable_port);
 
+static struct dsa_port *b53_preferred_default_local_cpu_port(struct dsa_switch *ds)
+{
+	struct b53_device *dev = ds->priv;
+	struct dsa_port *cpu_dp;
+
+	/*
+	 * Northstar SoCs devices have 3 Ethernet controllers and 3 CPU ports:
+	 * 5 (IMP1), 7, 8 (IMP0). This design was meant for dual IMP setups when
+	 * WAN traffic goes to port 5 and LAN traffic goes to port 8.
+	 *
+	 * While all 3 ports support Broadcom header, ports 5 and 7 have their
+	 * limitations. Features that relay on trapping to CPU (e.g. EAP, STP)
+	 * won't work when using those as CPU ones.
+	 *
+	 * Prefer CPU port 8 if available.
+	 */
+	if (is5301x(dev)) {
+		cpu_dp = dsa_to_port(ds, B53_CPU_PORT);
+
+		if (cpu_dp && dsa_port_is_cpu(cpu_dp))
+			return cpu_dp;
+	}
+
+	return NULL;
+}
+
 void b53_brcm_hdr_setup(struct dsa_switch *ds, int port)
 {
 	struct b53_device *dev = ds->priv;
@@ -2903,6 +2929,7 @@ static const struct dsa_switch_ops b53_switch_ops = {
 	.port_setup		= b53_setup_port,
 	.port_enable		= b53_enable_port,
 	.port_disable		= b53_disable_port,
+	.preferred_default_local_cpu_port = b53_preferred_default_local_cpu_port,
 	.support_eee		= b53_support_eee,
 	.set_mac_eee		= b53_set_mac_eee,
 	.set_ageing_time	= b53_set_ageing_time,
-- 
2.51.0

