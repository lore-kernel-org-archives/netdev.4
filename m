Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514879;
	b=eBkJzpq+draMYFtZKVUbLkd3xcE19hoioGa4iHn08/BiLg1+ui7SZgKM8SGbWKPiLH6p
	 1H6KS0ILdSXjO2p05rHhrRLA3pjmaIKKECs5n2bW9vhmwa8AIzLbU19r2USm7muKhecUN
	 ltBobSEIvBOM7NccxgEnr+tswzFySkqyXoSeeynIjR8okMgRsTz0lVnKBYiEueLw8WBNn
	 /uqQdbxpWDz6Ty3zugvWx9s1j+Yd3DX8EXdxoFP0v+2BYgTAj44nSdiHNWDDc5No6XL18
	 0NmhnTSVfXaeGk+FmAHfsrkHRPrYWIN+rXwWUXDA8cbB3SYX+haBnxGHLzSyobnj+XQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VFGhBFzaJEB4KGcKmZQoOLohvgwzOxRlC7GHmsg/AB0=;
	b=GjsIdm2GUxjKDEnNRzPFSh7c3UmrHLVYK6XrvO1JHEZIuJnhn7ho2Ppy8cQ/jgAxAN8y
	 9slqZOmyHy6gulyPsNAl80+URusEF59y6Fd1ree1/zpv4O8EQ+B9xnvKLLUxdf5y7Qdw1
	 bf+aZmsiR4X/H3gwzYLri/M0xy/7NVpj/gGUw4GlguT8brmb/hnh8tprTmj1b5WyV4Uue
	 /7L7a+Qo5qMFNH0zF3EBWdX0FUpTTL7NYE74/Nxm+HTvkD3PMAbZnPTH+7RT1mS8v4mnT
	 MBjGFeaZSMDpev9ebxeIkEKeqNoaLTr63RzZtkPTVwRoSW+r+fuTA1ljpObMqqtc9MQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=blackwall.org;
	spf=none smtp.mailfrom=blackwall.org;
	dkim=pass header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=m6JABO8n;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B50C8606A69E
	for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 13:41:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B50C8606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=blackwall.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=blackwall.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blackwall.org header.i=@blackwall.org header.a=rsa-sha256 header.s=google header.b=m6JABO8n
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4cf418d85bbso489095f8f.2
        for <netdev@vger.kernel.org>; Thu, 17 Dec 2026 05:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blackwall.org; s=google; t=1797514877; x=1798119677; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VFGhBFzaJEB4KGcKmZQoOLohvgwzOxRlC7GHmsg/AB0=;
        b=m6JABO8nIkk7K5ciKlxNNzXFNLs5+G1C4m32EiKZ2gKA2wuahoSi5BhL9zwizDHDCO
         IbCPy+dSAEX/ac8hGSaFHgs7IEmiH9zuz3wsto5uAbIii/TWxLxzINHi3bBAcMcPuNSm
         0PO7/+CtlIPLHHB5SB3ZCfuBl4h8cZLUggW25R/ApjALqMAp32NXtbRwOMgFb79rv+CR
         8cyZUHyFSqNQpAjLfWdLzxf5kMqkUPTFlzOFN6vy5MyBROFpDYY1aX+ouIaTg2stWpvp
         NdmipNP2wUlWgzzQ1A544M/HVIDzsm6sB4zJ+BlvMGOxjSGCG8EL5QtERhxb/WZB798P
         A27w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797514877; x=1798119677;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VFGhBFzaJEB4KGcKmZQoOLohvgwzOxRlC7GHmsg/AB0=;
        b=YgnGu15/kmLKYOzXDMJk3b1nO3WuGKNhAuoBEl9fFWZ6LWNErLQ4idzdWbkugRy0UI
         FV/fhKkHSe5iT9TQOydlPh0051yd7spJCkayTxqr4vs1qPEQIAVw3k1fWAVnpQG8eL23
         tLrFzTcvRDwsqaRYVjVYlUfekR3qJgfquviPfb2H3LQsmDKBH6WeC9g7qbr+VR4JHQSk
         v1gozHZSfqQDuESQNmwIe5ixP7VZx0ROOuai1g2xwq0TuUSX8c9WWLrp9UiOet5mrrUf
         EZ3LeEv2hWdbxq9TtAVIZqq7QPxeeRbeNpFMxYj/B9mqnJbNCNcN2VUd+4++xwD+KQMZ
         MzBw==
X-Forwarded-Encrypted: i=1; AL+hErE2TTUP55mjb1xJydpLAg3s8aPukd2a6ZX6Vk8fK4qi14XLQRO7VSS3IHxc6QNhfb/3dP1nLQk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBGQ2s//TjNtOJz+CEhTruQ4kS1zTIIBci3KFi37JEmS7okMRV
	34vwTOLCnO6ABoNVab13cgGGwtGMWFQEmg+V8cOurzShtfzNappdgx5C5+oXrwk8B0c=
X-Gm-Gg: AZFdTZexS1lfAPCNwBbbVpV4b7fIukRJN7yQxfdKwfgoMptqIDBpquktkG4c71P75pP
	V0OomHzFYYUkJBIoLW/tdC6+HaQo60Sfrc92bgvAg4AcfSO4OEjohAUm2P9IhQe1U6ZvTfZHh+O
	Fcsq/6EstA4OrFzoBgLyVTX02OitAxUX88KzsU1voIMdtRdFJg3SSPuNwG1cO6BH8NW0rLsddCT
	2oKnJdWDGpACUnGp95AKl5l8oLD+9YWRvuhJ6q/P1uAIzc+d4Lsg5zDATAibi5iQj6oriOqFPj/
	LslBxaItOCoal7zEmnc+AvZvRGFUFLek2IE0fb+grBo8s9zsymcn4PxI1ieVQGaKA4llttaDK7w
	BHZDNA2f2l3zshWQjXZQ9lBGIzZ/Eii7YQ3ZlbpJ4cLAhI4umtIxniIlL49jE1z9zeR08RhTLtH
	J+l9OpgMeRSExG9xTbtk6pZ47IJ7t/4QvbNyeNvw0UBovfhcrHyXBdYnkWmFRo2VqORjpEooixa
	bPXjKfn/h1rYfy279CkcFOjPAHIghqwbQQBI4GTwl5ErggCx/9GGWhQSu+mTJU7IuiU3fqgbyWZ
	9OYkGqGf5sxU+EZKfYjxkf4WAacoskAks5v4mK6xkn46Sre8MgOcUwN/MKXghNGRtbV84feJ
X-Received: by 2002:a05:600d:82f2:b0:4bc:1b81:ef5d with SMTP id 5b1f17b1804b1-4bd9e0fb4bdmr32387485e9.31.1797514877050;
        Thu, 17 Dec 2026 05:41:17 -0800 (PST)
Received: from localhost (78-154-14-127.ip.btc-net.bg. [78.154.14.127])
        by smtp.gmail.com with UTF8SMTPSA id 5b1f17b1804b1-4bd8bfd2898sm206796615e9.12.2026.12.17.05.41.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 05:41:16 -0800 (PST)
From: Nikolay Aleksandrov <razor@blackwall.org>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Jakub Kicinski <kuba@kernel.org>,
	Jesper Dangaard Brouer <hawk@kernel.org>,
	Stanislav Fomichev <sdf@fomichev.me>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Mykola Lysenko <mykolal@meta.com>,
	Willem de Bruijn <willemb@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	netdev@vger.kernel.org,
	Nikolay Aleksandrov <razor@blackwall.org>
Subject: [PATCH bpf-next v3 09/12] libbpf: support XDP multi links
Date: Thu, 17 Dec 2026 15:40:59 +0200
Message-ID: <20261217134102.1002987-10-razor@blackwall.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261217134102.1002987-1-razor@blackwall.org>
References: <20261217134102.1002987-1-razor@blackwall.org>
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

Applications need a way to create XDP multi links without building
BPF_LINK_CREATE by hand, as bpf_program__attach_tcx() provides for tcx.
Add bpf_program__attach_xdp_multi() and pass the relative program or
link, expected revision and mode for BPF_XDP_INGRESS link creation.
Name the new attach type.

SEC("xdp") programs are loaded with expected_attach_type BPF_XDP, but a
multi link is created with BPF_XDP_INGRESS, so split
bpf_program_attach_fd() into bpf_program_attach_fd_type(), which takes
the attach type explicitly.

The mode is required. A tcx program gets its direction from its attach
type, but an XDP program carries no mode, so the caller passes
XDP_FLAGS_SKB_MODE or XDP_FLAGS_DRV_MODE in opts. NULL opts leave the
mode zero, which the kernel rejects with EINVAL. Both bpf_xdp_multi_opts
and bpf_link_create_opts place the mode before expected_revision, as the
kernel attribute does, which leaves no padding in bpf_xdp_multi_opts on
LP64.

Signed-off-by: Nikolay Aleksandrov <razor@blackwall.org>
---
v2:
 - Place the mode before expected_revision, as in the kernel
   attribute, so bpf_xdp_multi_opts has no padding hole and no
   trailing padding after its last field on LP64 (sashiko)
 - Add the sz comment that the other libbpf opts structs carry (sashiko)

Notes to Sashiko:
 - A NULL prog with ifindex 0 dereferences prog->name in the warning.
   Same as bpf_program__attach_tcx(); libbpf attach APIs do not take
   NULL programs.
 - NULL opts pass mode 0, which the kernel rejects with EINVAL, and
   there is no pr_warn() for it. The mode is required on purpose, as an
   XDP program carries no mode. bpf_xdp_multi_opts comments only sz, as
   bpf_tcx_opts and bpf_netkit_opts do; the required mode and its values
   are documented in xdp-multi.rst (patch 12).
 - expected_revision does not cover replacing the legacy program. By
   design: the revision guards multi link placement, and the legacy
   program sits at a fixed tail that cannot be a BPF_F_BEFORE or
   BPF_F_AFTER reference; documented in xdp-multi.rst (patch 12).
 - On 32-bit ABIs that align __u64 to 8 bytes the struct keeps 4
   bytes of padding in any field order, before expected_revision in
   this one; OPTS_VALID only checks the bytes after the last field.
---
 tools/lib/bpf/bpf.c      | 17 ++++++++++++
 tools/lib/bpf/bpf.h      |  6 +++++
 tools/lib/bpf/libbpf.c   | 57 ++++++++++++++++++++++++++++++++++++----
 tools/lib/bpf/libbpf.h   | 16 +++++++++++
 tools/lib/bpf/libbpf.map |  1 +
 5 files changed, 92 insertions(+), 5 deletions(-)

diff --git a/tools/lib/bpf/bpf.c b/tools/lib/bpf/bpf.c
index 363e997b327a..447f758497ea 100644
--- a/tools/lib/bpf/bpf.c
+++ b/tools/lib/bpf/bpf.c
@@ -953,6 +953,23 @@ int bpf_link_create(int prog_fd, int target_fd,
 		if (!OPTS_ZEROED(opts, tcx))
 			return libbpf_err(-EINVAL);
 		break;
+	case BPF_XDP_INGRESS:
+		relative_fd = OPTS_GET(opts, xdp.relative_fd, 0);
+		relative_id = OPTS_GET(opts, xdp.relative_id, 0);
+		if (relative_fd && relative_id)
+			return libbpf_err(-EINVAL);
+		if (relative_id) {
+			attr.link_create.xdp.relative_id = relative_id;
+			attr.link_create.flags |= BPF_F_ID;
+		} else {
+			attr.link_create.xdp.relative_fd = relative_fd;
+		}
+		attr.link_create.xdp.expected_revision =
+			OPTS_GET(opts, xdp.expected_revision, 0);
+		attr.link_create.xdp.mode = OPTS_GET(opts, xdp.mode, 0);
+		if (!OPTS_ZEROED(opts, xdp))
+			return libbpf_err(-EINVAL);
+		break;
 	case BPF_NETKIT_PRIMARY:
 	case BPF_NETKIT_PEER:
 		relative_fd = OPTS_GET(opts, netkit.relative_fd, 0);
diff --git a/tools/lib/bpf/bpf.h b/tools/lib/bpf/bpf.h
index dcda58ea9cb2..2af93be88f24 100644
--- a/tools/lib/bpf/bpf.h
+++ b/tools/lib/bpf/bpf.h
@@ -474,6 +474,12 @@ struct bpf_link_create_opts {
 			__u32 relative_id;
 			__u64 expected_revision;
 		} tcx;
+		struct {
+			__u32 relative_fd;
+			__u32 relative_id;
+			__u32 mode;
+			__u64 expected_revision;
+		} xdp;
 		struct {
 			__u32 relative_fd;
 			__u32 relative_id;
diff --git a/tools/lib/bpf/libbpf.c b/tools/lib/bpf/libbpf.c
index e9131190acf5..b7310adc4ff6 100644
--- a/tools/lib/bpf/libbpf.c
+++ b/tools/lib/bpf/libbpf.c
@@ -123,6 +123,7 @@ static const char * const attach_type_name[] = {
 	[BPF_XDP_DEVMAP]		= "xdp_devmap",
 	[BPF_XDP_CPUMAP]		= "xdp_cpumap",
 	[BPF_XDP]			= "xdp",
+	[BPF_XDP_INGRESS]		= "xdp_ingress",
 	[BPF_SK_REUSEPORT_SELECT]	= "sk_reuseport_select",
 	[BPF_SK_REUSEPORT_SELECT_OR_MIGRATE]	= "sk_reuseport_select_or_migrate",
 	[BPF_PERF_EVENT]		= "perf_event",
@@ -15082,11 +15083,11 @@ static int attach_lsm(const struct bpf_program *prog, long cookie, struct bpf_li
 }
 
 static struct bpf_link *
-bpf_program_attach_fd(const struct bpf_program *prog,
-		      int target_fd, const char *target_name,
-		      const struct bpf_link_create_opts *opts)
+bpf_program_attach_fd_type(const struct bpf_program *prog, int target_fd,
+			   const char *target_name,
+			   enum bpf_attach_type attach_type,
+			   const struct bpf_link_create_opts *opts)
 {
-	enum bpf_attach_type attach_type;
 	struct bpf_link *link;
 	int prog_fd, link_fd;
 
@@ -15101,7 +15102,6 @@ bpf_program_attach_fd(const struct bpf_program *prog,
 		return libbpf_err_ptr(-ENOMEM);
 	link->detach = &bpf_link__detach_fd;
 
-	attach_type = bpf_program__expected_attach_type(prog);
 	link_fd = bpf_link_create(prog_fd, target_fd, attach_type, opts);
 	if (link_fd < 0) {
 		link_fd = -errno;
@@ -15115,6 +15115,17 @@ bpf_program_attach_fd(const struct bpf_program *prog,
 	return link;
 }
 
+static struct bpf_link *
+bpf_program_attach_fd(const struct bpf_program *prog,
+		      int target_fd, const char *target_name,
+		      const struct bpf_link_create_opts *opts)
+{
+	enum bpf_attach_type type = bpf_program__expected_attach_type(prog);
+
+	return bpf_program_attach_fd_type(prog, target_fd, target_name, type,
+					  opts);
+}
+
 struct bpf_link *
 bpf_program__attach_cgroup(const struct bpf_program *prog, int cgroup_fd)
 {
@@ -15202,6 +15213,42 @@ bpf_program__attach_tcx(const struct bpf_program *prog, int ifindex,
 	return bpf_program_attach_fd(prog, ifindex, "tcx", &link_create_opts);
 }
 
+struct bpf_link *
+bpf_program__attach_xdp_multi(const struct bpf_program *prog, int ifindex,
+			      const struct bpf_xdp_multi_opts *opts)
+{
+	LIBBPF_OPTS(bpf_link_create_opts, link_create_opts);
+	__u32 relative_id;
+	int relative_fd;
+
+	if (!OPTS_VALID(opts, bpf_xdp_multi_opts))
+		return libbpf_err_ptr(-EINVAL);
+
+	relative_id = OPTS_GET(opts, relative_id, 0);
+	relative_fd = OPTS_GET(opts, relative_fd, 0);
+
+	if (!ifindex) {
+		pr_warn("prog '%s': target netdevice ifindex cannot be zero\n",
+			prog->name);
+		return libbpf_err_ptr(-EINVAL);
+	}
+	if (relative_fd && relative_id) {
+		pr_warn("prog '%s': relative_fd and relative_id cannot be set at the same time\n",
+			prog->name);
+		return libbpf_err_ptr(-EINVAL);
+	}
+
+	link_create_opts.xdp.expected_revision =
+		OPTS_GET(opts, expected_revision, 0);
+	link_create_opts.xdp.relative_fd = relative_fd;
+	link_create_opts.xdp.relative_id = relative_id;
+	link_create_opts.xdp.mode = OPTS_GET(opts, mode, 0);
+	link_create_opts.flags = OPTS_GET(opts, flags, 0);
+
+	return bpf_program_attach_fd_type(prog, ifindex, "xdp_multi",
+					  BPF_XDP_INGRESS, &link_create_opts);
+}
+
 struct bpf_link *
 bpf_program__attach_netkit(const struct bpf_program *prog, int ifindex,
 			   const struct bpf_netkit_opts *opts)
diff --git a/tools/lib/bpf/libbpf.h b/tools/lib/bpf/libbpf.h
index 56300be81016..bd0825b3172c 100644
--- a/tools/lib/bpf/libbpf.h
+++ b/tools/lib/bpf/libbpf.h
@@ -973,6 +973,22 @@ LIBBPF_API struct bpf_link *
 bpf_program__attach_netkit(const struct bpf_program *prog, int ifindex,
 			   const struct bpf_netkit_opts *opts);
 
+struct bpf_xdp_multi_opts {
+	/* size of this struct, for forward/backward compatibility */
+	size_t sz;
+	__u32 flags;
+	__u32 relative_fd;
+	__u32 relative_id;
+	__u32 mode;
+	__u64 expected_revision;
+	size_t :0;
+};
+#define bpf_xdp_multi_opts__last_field expected_revision
+
+LIBBPF_API struct bpf_link *
+bpf_program__attach_xdp_multi(const struct bpf_program *prog, int ifindex,
+			      const struct bpf_xdp_multi_opts *opts);
+
 struct bpf_cgroup_opts {
 	/* size of this struct, for forward/backward compatibility */
 	size_t sz;
diff --git a/tools/lib/bpf/libbpf.map b/tools/lib/bpf/libbpf.map
index d91512dd521b..1436c6b7685a 100644
--- a/tools/lib/bpf/libbpf.map
+++ b/tools/lib/bpf/libbpf.map
@@ -477,6 +477,7 @@ LIBBPF_1.8.0 {
 LIBBPF_1.9.0 {
 	global:
 		bpf_get_next_id_opts;
+		bpf_program__attach_xdp_multi;
 		bpf_program__load;
 		bpf_program__load_strategy;
 		bpf_program__set_load_strategy;
-- 
2.47.3

