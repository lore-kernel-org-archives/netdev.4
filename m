Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576905;
	b=QZgCOhM7hUjak2+wI6bTcHBR0Ef8IQYQnr01ZZZXMQrWQoegFG1P3KdDCQGslBGrX6/O
	 yOdUIshRPnlrfEI64BzVXN+BBN3sGuIU7nthiIQgsMZKSBdAxg/ReXDsluyQkYyHB1owm
	 MlQ5ryRD5fyXiqaFXxRz+bWPnJGe4Bb9UWAzkoNiHi87E/sxtq4d8olAzMaDPPXLyEEPL
	 3CuaRCJ4+V5qj8NPRHCnCFh6jDcDZwc6cHeLxjBh7D/8eUXEc6fcsRfhJ45Z/wtG+MuzQ
	 /AAviFBui+1gAoBxrHA45Lt/llDFvpHWCbIRxrGeUA0Gi5TH77abqca+/o6EYp9lM7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576905;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1YT4fNZZvZeCVUVOK7SRedInxdcS2qJEvCTbya4zG6c=;
	b=hILGpjNsEzrovQOByIaZ1SeWIGmDmlis5AlAjSW1n2Yfw7a+mB2vbRyEKTCT7NOrhWJ5
	 FcO4IME//sUwSZ6YIaZ2azvCOaHQXvOeHO5YxYvQm9wSMTAj1klr63YEIV+xQBq6Bz1b6
	 EfYwjXWObDDbCz+NU6OVRfQPrZv3F4oMum6J4woUiWjAGNRKd9EBiUKUlrAJCTDB7gUrT
	 ZdH57TfP+ucxPnDWlkt2ZIDZ/36O8y5vnfZTfL81Dy2td7n2FvrhiJincq9V+NNzG3KIz
	 7X8mvfmLIp4RdLdRiHal48kM8rVVYLQiRbwXdYzItt3Qq5RLq/lYByCARoVoAKCv8kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=networkplumber.org;
	spf=pass smtp.mailfrom=networkplumber.org;
	dkim=pass header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="tABsb3L/";
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44E21606A31F
	for <netdev@vger.kernel.org>; Sun,  6 Dec 2026 17:08:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44E21606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=networkplumber.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=networkplumber-org.20260707.gappssmtp.com header.i=@networkplumber-org.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=tABsb3L/
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so75163a12.1
        for <netdev@vger.kernel.org>; Sun, 06 Dec 2026 09:08:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=networkplumber-org.20260707.gappssmtp.com; s=20260707; t=1796576904; x=1797181704; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1YT4fNZZvZeCVUVOK7SRedInxdcS2qJEvCTbya4zG6c=;
        b=tABsb3L/NE9po1XpX2SlDcbe/arfXVI1qdjZd3Hhps6tI8G9mod5FD8++mVir5nyRf
         qq+h2KXQnU80sXLL9ZmC4Rxx1hu2FLIUD+1hsSEoU96le2qb8n4AGheibkxhcSNuCpWa
         9pTCk0JRclwbXKJ4E7TE6QKUeb9hshMm5CKqGWao66EplDb4bohHfO9uri6pja7GvtUR
         OSjA8AI2BcLuljoGY70ebUZP83IdNjSHQuGnWbR01Cd5vwJIOE65OiZ8DxSfxK4RfgeW
         08LhkdZrMxi4qew19IiM/k+GvIkgsiNWmok61yYWbm7e9jFqUpTtwHVeNb4xh6wu7GYZ
         rBhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796576904; x=1797181704;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1YT4fNZZvZeCVUVOK7SRedInxdcS2qJEvCTbya4zG6c=;
        b=IoVtdsTvQUrL6o/MJ3Lmf48I+M/KT1+7ubAZKYYPAk5iiwJllCsa8VBSpMbzpMWXM+
         8XoqF3T0dlDFAc/nMrBrIKDYbcxZpNDl530BNnbQiiIdVbfqmxjuvsbCuQ3Nrevi4U2P
         HVlA+nK5rxptN9p/H69ssWiSDNVpkxZ5PsB0mMXnNTgZfvADUMMejmp3+bkQs+5ZV7tT
         Hp6qSSOjm09OARC4PDnb845YcjeW/HQeOBg/vw+3XsU/YC6bK/kSqFiaN/9bXfffI+GG
         K+F4jMnfzPGZroOZGpUF45HaXkDtbRZEq17C5x4w1Q7F1qN9N7D6pKlNGwvWXRoKtnlZ
         zs8w==
X-Gm-Message-State: AB4q+uGzDTbFwwcoJF7iYUjYFNiRTvhw/6l7t3bymo862z0QMORltXiV
	GqDQTmG0STzpOFMUmbXgaBhYaWqfqpBHkVDC1HbP4y55eCORS1GPH0s4b6IlaRytoyOe6wI+KaB
	asbqNU0o=
X-Gm-Gg: AZFdTZdTa3QfEoNoCEfgNOpgd07g1Ucw69RZPVYceINxqhkYU3f2IKSRzSZbr3zapq8
	OW1Rt3jEmqrB/iAFTp3vYbZ9c9jcB5ab7hDKnadYAHAu5pcXlyhhLi7zwaY2SfhqNfMXAydeqCO
	Be3IDA0JOziaa9Z5sF7VVUCCkP2z/5YKGXoxXYi1AXiBcn4t/DFNoVHEWfe6J9XvZP51EoTRvto
	b/uAi69f/EVs8WJvd8A5jYQti9s+NwFpLvdYnuoSBfYUaAqLr00X0gZ16SCuCM1FwAGaO6RBPO3
	csfVl5/u87460MAL7pzfYCKkhPjnD0GOnph29XyxcuUXsfx7d3Qo5Gf7ERzBJ1L11DK0WfDdnOE
	8MG3iLmA2QDeH38uYfimO7WwGX1cojmV3yl6Oyyz5EbC6NCXmVRPqV1GRHZ2ler34I0ClZYjH7/
	ZPdG/fOD7gc730ss7zwkw2LYIc5KuU8J3qTVVve3vrLVA4HProDPmt24Rgijq658UZswVDQCEVy
	R+529G8EaoGqXKynSTJEx8EgMW6t3CONh2rRWk/HQURgdzt46A0V9zeVxF1H52VESPEk9axtprq
	6/xbjmMUSmB7o+KUh7Tzv2vPpiVdxiHUGWdmNVKIHWvZGtUpWBnGTl2WKGRQZXnLkaBN
X-Received: by 2002:a17:90b:4488:b0:3b4:fa3:36de with SMTP id 98e67ed59e1d1-3b5e063a901mr7814452a91.51.1796576904569;
        Sun, 06 Dec 2026 09:08:24 -0800 (PST)
Received: from phoenix.lan (204-195-112-43.wavecable.com. [204.195.112.43])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d7a6b5sm17982438a91.14.2026.12.06.09.08.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 09:08:24 -0800 (PST)
From: Stephen Hemminger <stephen@networkplumber.org>
To: netdev@vger.kernel.org
Cc: dsahern@kernel.org,
	Stephen Hemminger <stephen@networkplumber.org>
Subject: [PATCH 5/6] xtables: update bundled xtables.h from iptables 1.8.13
Date: Sun,  6 Dec 2026 09:08:19 -0800
Message-ID: <20261206170819.2400858-1-stephen@networkplumber.org>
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

The copy in include/ lets tc build where the installed iptables headers
are older than what iproute2 expects, the same reason the uapi headers
are carried here. It was last imported in 2016 by 5cd1adba and adapted
in 2019 by bfa757e0, so it has drifted.

Taken verbatim from iptables v1.8.13 with the two iproute2 deltas
re-applied: the SPDX identifier, and the XTABLES_VERSION_CODE >= 12
guards around xt_xlate and the xlate members of xtables_match and
xtables_target. Upstream has those unconditional because it ships its
own libxtables; here XTABLES_VERSION_CODE comes from the system
xtables-version.h, so the guards are what allow building against a
pre-12 libxtables.

em_ipt.c and em_ipset.c need no change. They use none of the new API,
and neither lays out an xtables struct itself, so the added
xt_option_entry and xt_option_call members stay internal to the library.

Signed-off-by: Stephen Hemminger <stephen@networkplumber.org>
---
 include/xtables.h | 159 ++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 138 insertions(+), 21 deletions(-)

diff --git a/include/xtables.h b/include/xtables.h
index 583619f4..d02fb507 100644
--- a/include/xtables.h
+++ b/include/xtables.h
@@ -13,6 +13,7 @@
 #include <stdbool.h>
 #include <stddef.h>
 #include <stdint.h>
+#include <netinet/ether.h>
 #include <netinet/in.h>
 #include <net/if.h>
 #include <linux/types.h>
@@ -62,7 +63,6 @@ struct in_addr;
  * %XTTYPE_SYSLOGLEVEL:	syslog level by name or number
  * %XTTYPE_HOST:	one host or address (ptr: union nf_inet_addr)
  * %XTTYPE_HOSTMASK:	one host or address, with an optional prefix length
- * 			(ptr: union nf_inet_addr; only host portion is stored)
  * %XTTYPE_PROTOCOL:	protocol number/name from /etc/protocols (ptr: uint8_t)
  * %XTTYPE_PORT:	16-bit port name or number (supports %XTOPT_NBO)
  * %XTTYPE_PORTRC:	colon-separated port range (names acceptable),
@@ -70,6 +70,7 @@ struct in_addr;
  * %XTTYPE_PLEN:	prefix length
  * %XTTYPE_PLENMASK:	prefix length (ptr: union nf_inet_addr)
  * %XTTYPE_ETHERMAC:	Ethernet MAC address in hex form
+ * %XTTYPE_ETHERMACMASK: Ethernet MAC address in hex form with optional mask
  */
 enum xt_option_type {
 	XTTYPE_NONE,
@@ -94,6 +95,7 @@ enum xt_option_type {
 	XTTYPE_PLEN,
 	XTTYPE_PLENMASK,
 	XTTYPE_ETHERMAC,
+	XTTYPE_ETHERMACMASK,
 };
 
 /**
@@ -123,6 +125,7 @@ enum xt_option_flags {
  * @size:	size of the item pointed to by @ptroff; this is a safeguard
  * @min:	lowest allowed value (for singular integral types)
  * @max:	highest allowed value (for singular integral types)
+ * @base:	assumed base of parsed value for integer types (default 0)
  */
 struct xt_option_entry {
 	const char *name;
@@ -130,7 +133,7 @@ struct xt_option_entry {
 	unsigned int id, excl, also, flags;
 	unsigned int ptroff;
 	size_t size;
-	unsigned int min, max;
+	unsigned int min, max, base;
 };
 
 /**
@@ -168,7 +171,9 @@ struct xt_option_call {
 		struct {
 			uint32_t mark, mask;
 		};
-		uint8_t ethermac[6];
+		struct {
+			uint8_t ethermac[ETH_ALEN], ethermacmask[ETH_ALEN];
+		};
 	} val;
 	/* Wished for a world where the ones below were gone: */
 	union {
@@ -204,6 +209,7 @@ struct xtables_lmap {
 
 enum xtables_ext_flags {
 	XTABLES_EXT_ALIAS = 1 << 0,
+	XTABLES_EXT_WATCHER = 1 << 1,
 };
 
 #if XTABLES_VERSION_CODE >= 12
@@ -213,20 +219,19 @@ struct xt_xlate_mt_params {
 	const void			*ip;
 	const struct xt_entry_match	*match;
 	int				numeric;
-	bool				escape_quotes;
+	bool				escape_quotes;	/* not used anymore, retained for ABI */
 };
 
 struct xt_xlate_tg_params {
 	const void			*ip;
 	const struct xt_entry_target	*target;
 	int				numeric;
-	bool				escape_quotes;
+	bool				escape_quotes; /* not used anymore, retained for ABI */
 };
 #endif
 
 /* Include file for additions: new matches and targets. */
-struct xtables_match
-{
+struct xtables_match {
 	/*
 	 * ABI/API version this module requires. Must be first member,
 	 * as the rest of this struct may be subject to ABI changes.
@@ -305,8 +310,7 @@ struct xtables_match
 	unsigned int loaded; /* simulate loading so options are merged properly */
 };
 
-struct xtables_target
-{
+struct xtables_target {
 	/*
 	 * ABI/API version this module requires. Must be first member,
 	 * as the rest of this struct may be subject to ABI changes.
@@ -437,6 +441,17 @@ struct xtables_globals
 
 #define XT_GETOPT_TABLEEND {.name = NULL, .has_arg = false}
 
+/*
+ * enum op-
+ *
+ * For writing clean nftables translations code
+ */
+enum xt_op {
+	XT_OP_EQ,
+	XT_OP_NEQ,
+	XT_OP_MAX,
+};
+
 #ifdef __cplusplus
 extern "C" {
 #endif
@@ -446,10 +461,12 @@ extern struct xtables_match *xtables_matches;
 extern struct xtables_target *xtables_targets;
 
 extern void xtables_init(void);
+extern void xtables_fini(void);
 extern void xtables_set_nfproto(uint8_t);
 extern void *xtables_calloc(size_t, size_t);
 extern void *xtables_malloc(size_t);
 extern void *xtables_realloc(void *, size_t);
+char *xtables_strdup(const char *);
 
 extern int xtables_insmod(const char *, const char *, bool);
 extern int xtables_load_ko(const char *, bool);
@@ -462,8 +479,14 @@ extern struct option *xtables_merge_options(struct option *origopts,
 extern int xtables_init_all(struct xtables_globals *xtp, uint8_t nfproto);
 extern struct xtables_match *xtables_find_match(const char *name,
 	enum xtables_tryload, struct xtables_rule_match **match);
+extern struct xtables_match *xtables_find_match_revision(const char *name,
+	enum xtables_tryload tryload, struct xtables_match *match,
+	int revision);
 extern struct xtables_target *xtables_find_target(const char *name,
 	enum xtables_tryload);
+struct xtables_target *xtables_find_target_revision(const char *name,
+	enum xtables_tryload tryload, struct xtables_target *target,
+	int revision);
 extern int xtables_compatible_revision(const char *name, uint8_t revision,
 				       int opt);
 
@@ -513,6 +536,18 @@ extern void xtables_ip6parse_any(const char *, struct in6_addr **,
 extern void xtables_ip6parse_multiple(const char *, struct in6_addr **,
 	struct in6_addr **, unsigned int *);
 
+/* Absolute file name for network data base files.  */
+#define XT_PATH_ETHERTYPES     "/etc/ethertypes"
+
+struct xt_ethertypeent {
+	char *e_name;           /* Official ethernet type name.  */
+	char **e_aliases;       /* Alias list.  */
+	int e_ethertype;        /* Ethernet type number.  */
+};
+
+extern struct xt_ethertypeent *xtables_getethertypebyname(const char *name);
+extern struct xt_ethertypeent *xtables_getethertypebynumber(int ethertype);
+
 /**
  * Print the specified value to standard output, quoting dangerous
  * characters if required.
@@ -528,24 +563,40 @@ extern void xtables_save_string(const char *value);
 #define FMT_VIA			0x0040
 #define FMT_NONEWLINE		0x0080
 #define FMT_LINENUMBERS		0x0100
+#define FMT_EBT_SAVE		0x0200
+#define FMT_C_COUNTS		0x0400
 
 #define FMT_PRINT_RULE (FMT_NOCOUNTS | FMT_OPTIONS | FMT_VIA \
                         | FMT_NUMERIC | FMT_NOTABLE)
 #define FMT(tab,notab) ((format) & FMT_NOTABLE ? (notab) : (tab))
 
 extern void xtables_print_num(uint64_t number, unsigned int format);
+extern int xtables_parse_mac_and_mask(const char *from, void *to, void *mask);
+extern int xtables_print_well_known_mac_and_mask(const void *mac,
+						 const void *mask);
+extern void xtables_print_mac(const unsigned char *macaddress);
+extern void xtables_print_mac_and_mask(const unsigned char *mac,
+				       const unsigned char *mask);
+
+extern void xtables_parse_val_mask(struct xt_option_call *cb,
+				   unsigned int *val, unsigned int *mask,
+				   const struct xtables_lmap *lmap);
+
+static inline void xtables_parse_mark_mask(struct xt_option_call *cb,
+					   unsigned int *mark,
+					   unsigned int *mask)
+{
+	xtables_parse_val_mask(cb, mark, mask, NULL);
+}
 
-#if defined(ALL_INCLUSIVE) || defined(NO_SHARED_LIBS)
-#	ifdef _INIT
-#		undef _init
-#		define _init _INIT
-#	endif
-	extern void init_extensions(void);
-	extern void init_extensions4(void);
-	extern void init_extensions6(void);
-#else
-#	define _init __attribute__((constructor)) _INIT
-#endif
+extern void xtables_print_val_mask(unsigned int val, unsigned int mask,
+				   const struct xtables_lmap *lmap);
+
+static inline void xtables_print_mark_mask(unsigned int mark,
+					   unsigned int mask)
+{
+	xtables_print_val_mask(mark, mask, NULL);
+}
 
 extern const struct xtables_pprot xtables_chain_protos[];
 extern uint16_t xtables_parse_protocol(const char *s);
@@ -579,6 +630,26 @@ extern void xtables_lmap_free(struct xtables_lmap *);
 extern int xtables_lmap_name2id(const struct xtables_lmap *, const char *);
 extern const char *xtables_lmap_id2name(const struct xtables_lmap *, int);
 
+/* xlate infrastructure */
+struct xt_xlate *xt_xlate_alloc(int size);
+void xt_xlate_free(struct xt_xlate *xl);
+void xt_xlate_add(struct xt_xlate *xl, const char *fmt, ...) __attribute__((format(printf,2,3)));
+void xt_xlate_add_nospc(struct xt_xlate *xl, const char *fmt, ...) __attribute__((format(printf,2,3)));
+#define xt_xlate_rule_add xt_xlate_add
+#define xt_xlate_rule_add_nospc xt_xlate_add_nospc
+void xt_xlate_set_add(struct xt_xlate *xl, const char *fmt, ...) __attribute__((format(printf,2,3)));
+void xt_xlate_set_add_nospc(struct xt_xlate *xl, const char *fmt, ...) __attribute__((format(printf,2,3)));
+void xt_xlate_add_comment(struct xt_xlate *xl, const char *comment);
+const char *xt_xlate_get_comment(struct xt_xlate *xl);
+void xl_xlate_set_family(struct xt_xlate *xl, uint8_t family);
+uint8_t xt_xlate_get_family(struct xt_xlate *xl);
+const char *xt_xlate_get(struct xt_xlate *xl);
+#define xt_xlate_rule_get xt_xlate_get
+const char *xt_xlate_set_get(struct xt_xlate *xl);
+
+/* informed target lookups */
+void xtables_announce_chain(const char *name);
+
 #ifdef XTABLES_INTERNAL
 
 /* Shipped modules rely on this... */
@@ -587,9 +658,55 @@ extern const char *xtables_lmap_id2name(const struct xtables_lmap *, int);
 #		define ARRAY_SIZE(x) (sizeof(x) / sizeof(*(x)))
 #	endif
 
+#if defined(ALL_INCLUSIVE) || defined(NO_SHARED_LIBS)
+#	ifdef _INIT
+#		undef _init
+#		define _init _INIT
+#	endif
+	extern void init_extensions(void);
+	extern void init_extensions4(void);
+	extern void init_extensions6(void);
+	extern void init_extensionsa(void);
+	extern void init_extensionsb(void);
+#else
+#	define _init __attribute__((constructor)) _INIT
+#	define EMPTY_FUNC_DEF(x) static inline void x(void) {}
+	EMPTY_FUNC_DEF(init_extensions)
+	EMPTY_FUNC_DEF(init_extensions4)
+	EMPTY_FUNC_DEF(init_extensions6)
+	EMPTY_FUNC_DEF(init_extensionsa)
+	EMPTY_FUNC_DEF(init_extensionsb)
+#	undef EMPTY_FUNC_DEF
+#endif
+
 extern void _init(void);
 
-#endif
+/**
+ * xtables_afinfo - protocol family dependent information
+ * @kmod:		kernel module basename (e.g. "ip_tables")
+ * @proc_exists:	file which exists in procfs when module already loaded
+ * @libprefix:		prefix of .so library name (e.g. "libipt_")
+ * @family:		nfproto family
+ * @ipproto:		used by setsockopt (e.g. IPPROTO_IP)
+ * @so_rev_match:	optname to check revision support of match
+ * @so_rev_target:	optname to check revision support of target
+ */
+struct xtables_afinfo {
+	const char *kmod;
+	const char *proc_exists;
+	const char *libprefix;
+	uint8_t family;
+	uint8_t ipproto;
+	int so_rev_match;
+	int so_rev_target;
+};
+
+extern const struct xtables_afinfo *afinfo;
+
+/* base offset of merged extensions' consecutive options */
+#define XT_OPTION_OFFSET_SCALE	256
+
+#endif /* XTABLES_INTERNAL */
 
 #ifdef __cplusplus
 } /* extern "C" */
-- 
2.53.0

