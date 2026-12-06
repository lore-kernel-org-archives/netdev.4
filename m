Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576352;
	b=gGHgp4XzU2niRKR/n1iSU6NOcAFnIWXw/SRhpxNtHnuiP7P2WSVHgwKUectxMewDRQqE
	 AU6mG13etvQEV7RxYfhuHvbiDK+qLnQJgOvAt3jWocwBHvnHvGWm3MD43yWrD2VWWydoY
	 sHlkfWbpefQoJJrMZzm1YhGu1zrQ8Im4pCQmCmjHk1TtWYlwqPUKnukFw2e5INrMDQCnN
	 PTv4T4piLmyrvyxaauV1iHAAXDgznMOilsLmNzrPGxo7D3ww9C0WGUEHV2cZgCZlUX4NJ
	 JuYBi5slYT68YXYn3d8njfWATRN3IidhfygAkuS34DUFjuxwcOy3XyzVzs6uBuvBAWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dkOFt/kUOjS8LSsvuOI4iKlM8HCf0oYN1ISYMuG7o8I=;
	b=qF1uEfKbnHmFNkoHEEMohktiRB8Qopw3NpJ3OiUdX7yhJpVGd1VtShxXc6mp0OLD6XGs
	 k4gQjELt5vbsHKkcBeBA+u/3T1K67oGivJ+iWoyN7/pTUNgrys91/fHyQfoBwTy+FCNV6
	 E6898zSU1/my3NROdimnBEwmKSdwJWlS0tJ49LfXpmDFQs+A3sxvf8bHFXHGX0yvKaUJL
	 YpZxopVUiiPZmDsoSqMPwfRfF3iZZhmaDeIMaE1CJDwy06EVETvmqv3cqvoD83DmgMZx6
	 c92NrHOcbGBF2JOis9xVORRRlTtdIkirv38T/ugL/8G3iijZCLPtRVgcdx3U0slbzyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aMwT4xNP;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A3E606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 16:59:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7A3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=aMwT4xNP
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c5ebbc5150so1519223b3a.3
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 08:59:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796576351; x=1797181151; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dkOFt/kUOjS8LSsvuOI4iKlM8HCf0oYN1ISYMuG7o8I=;
        b=aMwT4xNPNGrHPlBgsd//JGO7DBW59akHleh9UwJrS+CzMmuuCuFqM+d2AzgD0UhAy8
         7XwJEk13xwBAbxiomjfDMjHYkHbz6N0cdwRJSPWmI+zc9YpHm2dJGy6Xrwo8KT3jRYMP
         HK96hKWiuoMhRuWKwXXa5XG7/B6U5W8iPdy0EYfHbiHcRxTdEVHwO7Q82pNJNyzcXMNS
         MCRbk4VJKXK17pFkAVOeD3+kO7oUZjBFwaVKHcy4W5eUrYi5VnU7NFPrGTDCDi/nqaus
         dnX+EWl5lXQU8Zdgt+F/EPjsqyXdLuJWmQXZZQOoAYrXOd7FANpRV09aK4JcloU4HlCP
         Plmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576351; x=1797181151;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dkOFt/kUOjS8LSsvuOI4iKlM8HCf0oYN1ISYMuG7o8I=;
        b=ayvVIr6L+HkVwQWCpB+bw0tpRM9mYP7u0MYXvR1KJpra3lvZM2/r7/+2fq6L305ZeM
         cVLULUwtALtdNSGFjOo+vmyLbr7v4fQx0RSyYKRRzBga3Koq6pnkl8Z3KUK0x8GIOrWn
         HX9OklyU+4nO9g9o+nNJMitq/teglJz7IQjo7WQI2EXO0iWvESu6S9RFMYKi2VeT3k3B
         pEVq2R3y8gG32N8nfehSz6PbZ/f1v8REtjyXjM9a4Z2D77TVpua96JRleDKtv8tyGzHr
         v7ZI3JK6oBmLbicgiiU2iBWeiE8/YAtJjYG0QdfPnX+PUWuFe/WBAMj1wqpQXP3zeo6R
         tUFg==
X-Gm-Message-State: APuU4Z9+9dhD/EoTpo7KHgR5jNorBuTZ+KC/WriICBnznWPgXo7scCSx
	80nHMVUgZSet1LVwya9ig/pxiKhjgb53IXZAAfuy81JeV4CIAthHYrZWuUoIWIDwpSirwLKei7N
	0p/TIDoU=
X-Gm-Gg: AZFdTZf7A3PTEHZcwyO4HJ5ppHJ9bP/vfAbjjpBvnKax4+I7vhFFuH8SAcpI1nkqlBl
	6wV0/wOxbHgLbiMfyxwJeaXc6zqbiaMuKEEN6JcnfRbQKuBgXz/gISbXJQPrBAAq6EqQdHWMkLX
	iEZUtSxbMMAC6iqzVInkGhyRxMrpjDiHAwnvZhsjjaxTou7QECPtM3N5ZSRllS21HKbfd5/+2Vk
	LZCvzlDjpeZ0NVEw34gtyV2nr3ee5qxDDgOGeg0Z8eFscBfRKkoo/Z0F8PqI0X7ksNwkv0Kezao
	h3w8nAENYqly3KedKAYS0G5Nv8o1BVbBPaZ7L/GUl8+D7U4GhTmOvAW8PuRkshhnc5OfCMmYje8
	X81PGlaB41BGgQ7nBoKoseJAN0poFHofYBBm6y/ZOdFal6KJGKYPdeqym7vox5BnINyuEmYyBsk
	kj+XQ3dh751k1BSNTyFA0T16I+mbXpfJwhvhWbhy6zg02sw+JImhbUMs8DUy1zmwGVN7MG+FR4A
	4evxQ+EFQAdacAdqWxJRUT5CzKq9s92hsedSfnypnNjUgpKJMp+BvXxOHHXYSrS8XpYw+MNShU9
	JSjTbYfTpytVKKe4KbbDeJwBMna8CaWxHBlWojgN3duSz52xq4MPwsuAXR1C/z92eb9lPJn3GkM
	Cc1AI4eVR9JcpXQ==
X-Received: by 2002:a05:6a00:6c9e:b0:878:3783:8a88 with SMTP id d2e1a72fcca58-8de2e7c391dmr7310109b3a.52.1796576351259;
        Sun, 06 Dec 2026 08:59:11 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e0858fdea9sm1256748b3a.36.2026.12.06.08.59.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:59:10 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 2/6] tc: remove dead iptables build rules
Date: Sun,  6 Dec 2026 08:59:07 -0800
Message-ID: <20261206165907.2382951-1-stephen@networkplumber.org>
X-Mailer: git-send-email 2.53.0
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

45dc1046 ("remove support for iptables action") deleted m_ipt.c, m_xt.c
and m_xt_old.c along with every TCSO assignment, but left the rules that
built and installed them.

With no TCSO += remaining, TCSO has been empty ever since, so the
reference in the all: target and the install loop over it were no-ops.
The install symlink block only ever looked for m_xt.so and m_xt_old.so,
and the explicit rules for those two targets name sources that no longer
exist. IPT_LIB_DIR is also gone: configure stopped setting it and no
source reads the macro.

Installed file list is unchanged.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 tc/Makefile | 23 +----------------------
 1 file changed, 1 insertion(+), 22 deletions(-)

diff --git a/tc/Makefile b/tc/Makefile
index 6264a772..8aa432e7 100644
--- a/tc/Makefile
+++ b/tc/Makefile
@@ -79,8 +79,6 @@ TCMODULES += q_taprio.o
 TCMODULES += q_plug.o
 TCMODULES += q_ets.o
 
-TCSO :=
-
 ifneq ($(TC_CONFIG_NO_XT),y)
   ifeq ($(TC_CONFIG_XT),y)
     TCMODULES += em_ipt.o
@@ -105,9 +103,6 @@ TCLIB += tc_stab.o
 TCLIB += tc_qevent.o
 
 CFLAGS += -DCONFIG_GACT -DCONFIG_GACT_PROB
-ifneq ($(IPT_LIB_DIR),)
-	CFLAGS += -DIPT_LIB_DIR=\"$(IPT_LIB_DIR)\"
-endif
 
 LEX := flex
 CFLAGS += -DYY_NO_INPUT
@@ -118,7 +113,7 @@ MODDESTDIR := $(DESTDIR)$(LIBDIR)/tc
 	$(QUIET_CC)$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -shared -fpic $< -o $@
 
 
-all: tc $(TCSO)
+all: tc
 
 tc: $(TCOBJ) $(LIBNETLINK) libtc.a
 	$(QUIET_LINK)$(CC) $^ $(LDFLAGS) $(LDLIBS) -o $@
@@ -129,27 +124,11 @@ libtc.a: $(TCLIB)
 install: all
 	mkdir -p $(MODDESTDIR)
 	install -m 0755 tc $(DESTDIR)$(SBINDIR)
-	for i in $(TCSO); \
-	do install -m 755 $$i $(MODDESTDIR); \
-	done
-	if [ ! -f $(MODDESTDIR)/m_ipt.so ]; then \
-	if [ -f $(MODDESTDIR)/m_xt.so ]; \
-		then ln -s m_xt.so $(MODDESTDIR)/m_ipt.so ; \
-	elif [ -f $(MODDESTDIR)/m_xt_old.so ]; \
-		then ln -s m_xt_old.so $(MODDESTDIR)/m_ipt.so ; \
-	fi; \
-	fi
 
 clean:
 	rm -f $(TCOBJ) $(TCLIB) libtc.a tc *.so emp_ematch.tab.h; \
 	rm -f emp_ematch.tab.*
 
-m_xt.so: m_xt.c
-	$(QUIET_CC)$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -shared -fpic -o m_xt.so m_xt.c $$($(PKG_CONFIG) xtables --cflags --libs)
-
-m_xt_old.so: m_xt_old.c
-	$(QUIET_CC)$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -shared -fpic -o m_xt_old.so m_xt_old.c $$($(PKG_CONFIG) xtables --cflags --libs)
-
 em_ipset.o: CFLAGS += $$($(PKG_CONFIG) xtables --cflags)
 
 em_ipt.o: CFLAGS += $$($(PKG_CONFIG) xtables --cflags)
-- 
2.53.0

