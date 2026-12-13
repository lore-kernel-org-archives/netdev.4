Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171985;
	b=fXnWIkhuoSF+8j4DuG4zRWX82IrQrlvZoPPACa7aeESN2BxuId3Goz2Yk0fFJJMsDPac
	 muGDN7m3TnLB2TcIRe/HxwHzGlqs7wsDONc4DvPPReJYjY4g4SZcjf1na+uFfPfjIVrgJ
	 kGNi7xjkffq7AGKUICMjfLDHdha9bcZEuj+djtvX9a9Id+k8TKdT1YmAiBHdcs+oTnl+a
	 uMG+/Q+63aYaaf7SIqLR6r0aervgN7FJ0riWF1V51gZ0+BQvXAcZPDFMskoqYjJ9zWVRF
	 h5m7h3pwZGfosQLEZaT5wTiCSpwFslh2JlfWBEoyqpdJ9EmVlKlUWMayduBUNPyDQJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171985;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Spamd-Result:X-Rspamd-Action:
	 X-Rspamd-Server:X-Spam-Score:X-Spam-Level:X-Rspamd-Queue-Id:
	 X-Spam-Flag;
	bh=SS9OdwlPEYpgm1KXxaYqtHZviTOeVKEwbFNdg3exXTQ=;
	b=2O8YfxEf7ZLoud78dWsLupSaU7mwm1MKe3Bo1ROXYtVgvEYzPxznB1huROO3uUZ5YAd9
	 VLbGW89JQ+OTBlsmw5z4n+Y88aPA4fLKn+n4195qQF+rBIx70gdqRuRnlVujusUHdfPna
	 Z2AkF4lysVfzWikLxx2VQd0dpLTc38H7EG+hNl4w902gZPT1bQTztC9aa0WLQPqBWOiUr
	 WrQZPjG8QYzjmE05uuVD1K/OMXPe3cpA9zVaf+ZSt/llm+CQUjTRowyHEDHfje3VN+koA
	 E2ZXshgAUPHkzKytE8Kq61XUUX8R0lCRP2MpDBMyD7E+8GuV2NVhddIx2H/f5zYpokg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="Gg/vOiQ3";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="0F/t3wC3";
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b="Gg/vOiQ3";
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b="0F/t3wC3";
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A03606A31D;
	Sun, 13 Dec 2026 14:26:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17A03606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Gg/vOiQ3;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0F/t3wC3;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=Gg/vOiQ3;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=0F/t3wC3
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 3AF041F388;
	Sun, 13 Dec 2026 14:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797171983; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SS9OdwlPEYpgm1KXxaYqtHZviTOeVKEwbFNdg3exXTQ=;
	b=Gg/vOiQ3PEBYQveUJn1BNWF4VyyAO8aImtFgMdEJ73+8SxFmAolXVsmfK26VmpzzSiE+6A
	RkXf6yXHbYD+rrB669Xru9bZSv5oj1I47raOI8kWIVYcm1FYCXcT4PMdn8OE7+N3ZCG62v
	tCvAPhgSlpmAePDkWIuDK6TXh1M7ytE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797171983;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SS9OdwlPEYpgm1KXxaYqtHZviTOeVKEwbFNdg3exXTQ=;
	b=0F/t3wC3qSK7dTx5g+sDBHA1AfKa2OgFx4VF33UpZgf8kz0BTUW7bJD3PB1ObScpEMOliY
	6h6i2x29SqzPBWDQ==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b="Gg/vOiQ3";
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b="0F/t3wC3"
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797171983; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SS9OdwlPEYpgm1KXxaYqtHZviTOeVKEwbFNdg3exXTQ=;
	b=Gg/vOiQ3PEBYQveUJn1BNWF4VyyAO8aImtFgMdEJ73+8SxFmAolXVsmfK26VmpzzSiE+6A
	RkXf6yXHbYD+rrB669Xru9bZSv5oj1I47raOI8kWIVYcm1FYCXcT4PMdn8OE7+N3ZCG62v
	tCvAPhgSlpmAePDkWIuDK6TXh1M7ytE=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797171983;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=SS9OdwlPEYpgm1KXxaYqtHZviTOeVKEwbFNdg3exXTQ=;
	b=0F/t3wC3qSK7dTx5g+sDBHA1AfKa2OgFx4VF33UpZgf8kz0BTUW7bJD3PB1ObScpEMOliY
	6h6i2x29SqzPBWDQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 230AC13353;
	Sun, 13 Dec 2026 14:26:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id Df81GruqHmumKwAAD6G6ig:T15
	(envelope-from <fmancera@suse.de>); Sun, 13 Dec 2026 14:26:22 +0000
From: Fernando Fernandez Mancera <fmancera@suse.de>
To: netdev@vger.kernel.org
Cc: davem@davemloft.net,
	kuba@kernel.org,
	edumazet@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Richard Weinberger <richard@nod.at>,
	Anton Ivanov <anton.ivanov@cambridgegreys.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Tiwei Bie <tiwei.btw@antgroup.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Henry Barreto <me@henrybarreto.dev>,
	linux-um@lists.infradead.org,
	linux-wireless@vger.kernel.org
Subject: [PATCH net-next v5 14/16] net: replace CONFIG_INET with CONFIG_IPV4 guards for inetaddr notifiers
Date: Sun, 13 Dec 2026 15:24:19 +0100
Message-ID: <20261213142444.4623-15-fmancera@suse.de>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20261213142444.4623-1-fmancera@suse.de>
References: <20261213142444.4623-1-fmancera@suse.de>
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
X-Spamd-Result: default: False [-10.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SUSPICIOUS_RECIPS(1.50)[];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	MID_CONTAINS_FROM(1.00)[];
	R_MISSING_CHARSET(0.50)[];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	RBL_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCPT_COUNT_TWELVE(0.00)[18];
	MIME_TRACE(0.00)[0:+];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	ARC_NA(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	RCVD_TLS_ALL(0.00)[];
	TO_DN_SOME(0.00)[];
	RCVD_COUNT_TWO(0.00)[2];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	FREEMAIL_CC(0.00)[davemloft.net,kernel.org,redhat.com,suse.de,nod.at,cambridgegreys.com,sipsolutions.net,linux.intel.com,antgroup.com,linux-foundation.org,gmail.com,infradead.org,henrybarreto.dev,lists.infradead.org,vger.kernel.org];
	DBL_BLOCKED_OPENRESOLVER(0.00)[imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.de:dkim,suse.de:email];
	TAGGED_RCPT(0.00)[];
	RECEIVED_SPAMHAUS_BLOCKED_OPENRESOLVER(0.00)[2a07:de40:b281:106:10:150:64:167:received];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	FREEMAIL_ENVRCPT(0.00)[gmail.com]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -10.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 3AF041F388
X-Spam-Flag: NO

Historically, the mac80211 subsystem and the UML vector driver used
CONFIG_INET to guard IPv4-specific address notifiers, assuming that if
IP networking was enabled, IPv4 was guaranteed to be present. As part of
the effort to make CONFIG_IPV4 optional, this assumption is no longer
valid.

Update the conditional compilation guards around the IPv4 address change
notifier and its associated registration routines to explicitly check
for IS_ENABLED(CONFIG_IPV4). This ensures both compile successfully
without undefined references when building an IPv6-only kernel.

Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>
---
 arch/um/drivers/vector_kern.c |  2 +-
 net/mac80211/main.c           | 10 +++++-----
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/um/drivers/vector_kern.c b/arch/um/drivers/vector_kern.c
index 021f14780b45..32c724ba9640 100644
--- a/arch/um/drivers/vector_kern.c
+++ b/arch/um/drivers/vector_kern.c
@@ -1760,7 +1760,7 @@ static struct mc_device vector_mc = {
 	.remove		= vector_remove,
 };
 
-#ifdef CONFIG_INET
+#if IS_ENABLED(CONFIG_IPV4)
 static int vector_inetaddr_event(
 	struct notifier_block *this,
 	unsigned long event,
diff --git a/net/mac80211/main.c b/net/mac80211/main.c
index e03c2dbf4fb8..5e10ea3c7601 100644
--- a/net/mac80211/main.c
+++ b/net/mac80211/main.c
@@ -559,7 +559,7 @@ void ieee80211_restart_hw(struct ieee80211_hw *hw)
 }
 EXPORT_SYMBOL(ieee80211_restart_hw);
 
-#ifdef CONFIG_INET
+#if IS_ENABLED(CONFIG_IPV4)
 static int ieee80211_ifa_changed(struct notifier_block *nb,
 				 unsigned long data, void *arg)
 {
@@ -1660,7 +1660,7 @@ int ieee80211_register_hw(struct ieee80211_hw *hw)
 	wiphy_unlock(hw->wiphy);
 	rtnl_unlock();
 
-#ifdef CONFIG_INET
+#if IS_ENABLED(CONFIG_IPV4)
 	local->ifa_notifier.notifier_call = ieee80211_ifa_changed;
 	result = register_inetaddr_notifier(&local->ifa_notifier);
 	if (result)
@@ -1678,11 +1678,11 @@ int ieee80211_register_hw(struct ieee80211_hw *hw)
 
 #if IS_ENABLED(CONFIG_IPV6)
  fail_ifa6:
-#ifdef CONFIG_INET
+#if IS_ENABLED(CONFIG_IPV4)
 	unregister_inetaddr_notifier(&local->ifa_notifier);
 #endif
 #endif
-#if defined(CONFIG_INET) || defined(CONFIG_IPV6)
+#if IS_ENABLED(CONFIG_IPV4)
  fail_ifa:
 #endif
 	rtnl_lock();
@@ -1710,7 +1710,7 @@ void ieee80211_unregister_hw(struct ieee80211_hw *hw)
 	tasklet_kill(&local->tx_pending_tasklet);
 	tasklet_kill(&local->tasklet);
 
-#ifdef CONFIG_INET
+#if IS_ENABLED(CONFIG_IPV4)
 	unregister_inetaddr_notifier(&local->ifa_notifier);
 #endif
 #if IS_ENABLED(CONFIG_IPV6)
-- 
2.56.1

