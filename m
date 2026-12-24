Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798095184;
	b=SOarpIKYtIm9Y85gei8JE4ZetdSNeuWrtAiFHtlEFz72pNi0U6IA23anrC1DM+5YoblH
	 O2Cltq8xpc/YG6uUP0NfWwce30aol0ZA2S2cB73RU8afqA1vyiETtk+ZlduluFc1NiL35
	 mjJQ+Jgf2Xv1jlryYlYTPRf6hGe1rS04zv8iovgVOPH5Cy9rQSho6y4Q99DTgvshPypmD
	 N4krpXhWbDsalpzfw0z1Ix0l5HDUF0KsTXq/lAS2npje/0DI+HNZN/MuTh2X13nm6TDl+
	 LrYRvpU1lFR0DOYTQpazxUU0PjPl1XBivzeWejiZqZYpvWvwMDhH0xuct6PITMhyJ3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798095184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=sNVbEoowdATwcHDEImLU3oW+HPOdtBPETwg4XsKXq+8=;
	b=ZgHKNWoMLr/IUtcnYeosw9m+kX+yFSIdyLmwCQp9bQDXbBeD69mnucZlFotn4i8uHznF
	 vX9MBdGctnh7XRyyNHZHH/eB19zp8IqkNy0Nhm88/Y+dlKpVw6zprHmicvbUQEMPPFzO9
	 ety7a0RdNiUIK9UN/6kaZCiJ9FvoOG7JFosrntIaF52vnAIEls6OeLTZXMZVSzdJZEQtG
	 wwQvAmNCY+jfGfDt+PQZOoT5t0wcdZtl6Pz6dihMjLjnQLIQFBYBaI853n44SQJXX44s0
	 Fth1FHJqAzCEyWPCgORyje6oKqP37ljQt6J1FxMMuvZF9OeVkzGS+4QAV3MEeS3vdXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heRo0KDN;
	arc=none smtp.remote-ip=209.85.222.43
Received: from mail-ua1-f43.google.com (mail-ua1-f43.google.com [209.85.222.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E9D4606A31A
	for <netdev@vger.kernel.org>; Thu, 24 Dec 2026 06:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E9D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=heRo0KDN
Received: by mail-ua1-f43.google.com with SMTP id a1e0cc1a2514c-9828fee1b4bso695868241.3
        for <netdev@vger.kernel.org>; Wed, 23 Dec 2026 22:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798095182; x=1798699982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sNVbEoowdATwcHDEImLU3oW+HPOdtBPETwg4XsKXq+8=;
        b=heRo0KDNorC37wN3D1rpyzYJeKsOcxyUK5/wouvuSWN1vELt1z1Uy/LNo/lgCyddmy
         4cGk3uqUj50WCMa61QmP3ofyVfl/Os3bj79ZwULIZZEVvcm5cOTUSwFdw0WFIpquMPsz
         8mtvLPXOUpe3ARW1rKGF+gP3SDb4A+Byp9A59PzlEJa+QwHZHoo71LNOZjO6eEuY3K7B
         peSkZ+iUm7M5lFYgTm98fFlqY1bpGWXljMQb2Mbu62CpAK9yZTaNJeopX/Ck1h59l3FN
         zCBCuf7Nmrn1DpC9NHVySlBLjiGia7wbKHm/myrI5Ux7CMSGvRz/qz5OcrJ1SsRF5fA1
         GXDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798095182; x=1798699982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sNVbEoowdATwcHDEImLU3oW+HPOdtBPETwg4XsKXq+8=;
        b=wPYeGC+664EKnoISwqMcjcyvPuhfF6hhC35OP4r5kKrQGA1288PiRcKM3Ykf6i4TTV
         t/5iB5jfSQF6ccRnQQYK2+9KC2UsHpm1Y+ub8WJJviLfeDpv4UZXdRDlrnnF2dQ5YV06
         omt2fyVXf+f4G41gSKfVm/PCuUs+eTFVcwD0vATaKEBz+61h89UKQCsg6v72qdt6iwt+
         l8ODCf0ZInZiQT/rB42Kr3CxONXOhNGUEAlNv9m6/xlVOxmHMfnaBkh7b4PJZGF7CeS6
         1BChz0P8df1ZesKfQSSQNs4ZMdWw7MZVcAcnaOFYTAr68K3LXyiTi2M0Ps0O+JLqv8y0
         flWA==
X-Gm-Message-State: AB4q+uF18iylrqVARk/DCATW6FVcnHnCLKJ8iL0tXELTjUz7yZwP+pnW
	FO082RdR+lMEVkGp8agj/A+GbW2PxrKdWZHkEARrRPKDIqrARMDT0g+3SDzq/Bqv
X-Gm-Gg: AZFdTZcw4wXeia5CdPEBmzljnNrKByClqpTxQ9+WIT7HoFGgXctxZE8MYKRQwhS4lwN
	nbI6jDKzlwPlB5Qu7kQBEWbdF6a/KUK+jDmutuOFb8uiiZB4/7Npo18NzXDrQ7rQk6PFMubTRsW
	tncvce2QCKQPKtsLz5E+P+y+1Dtsyu9HLfWQ0wVCCJ9RvrcImwhvBlZDCbOdHgRarBdZ8drszRp
	dOpaGm9ysx+pHq440cK96up9WuaLoG/lcv0gg83hyi0TQC9Y6mCM99Qigq0SwDZHvoQl7O9fsRm
	2lEROSlQc46Ovjln/3Am4oUci+Wqu1h1aUL/8v4M7m/nG0N528S0AvW5n1agYVhWhutxdrSKXEN
	+s7DcIDihCA/FRGa9e8189nt1QzFQRxm+y5YwdqfgLcN3pgQhnz54IkmD207ADcN+B87U/GeBTa
	Bw3qUqL5MVyRNIWAZGtZ/3vRmRqBcofchV4oKXZFDPX1sBfIkkJO0RhlrsuDp9uAIFN6UVkE0Tf
	3NMWSWt55taKrBwevOwCYgD/pO3b1+PLTbx7IqhHSoVnEw4302nEf+4fWsO8drbYSpOGT4IXGkr
	dHpJPQwRMBKcb+scDOeMvXgtZGG7jIXqTAUbxewHZr0j2JA0Bd2M9zIYDrTIlWzx9UVfsgjm2qH
	C6ru2Pg==
X-Received: by 2002:a05:6102:441e:b0:7db:2856:2dc3 with SMTP id ada2fe7eead31-7ddc005bf57mr2887877137.29.1798095182356;
        Wed, 23 Dec 2026 22:53:02 -0800 (PST)
Received: from houminxi ([61.170.225.237])
        by smtp.googlemail.com with ESMTPSA id ada2fe7eead31-7dd9087b5cesm4765236137.3.2026.12.23.22.52.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:53:01 -0800 (PST)
From: Minxi Hou <houminxi@gmail.com>
To: netdev@vger.kernel.org
Cc: aconole@ovn.org,
	davem@davemloft.net,
	dev@openvswitch.org,
	echaudron@ovn.org,
	edumazet@kernel.org,
	horms@kernel.org,
	i.maximets@ovn.org,
	i.maximets@redhat.com,
	jesse@nicira.com,
	jhs@mojatatu.com,
	kuba@kernel.org,
	linux-kselftest@vger.kernel.org,
	matttbe@kernel.org,
	pabeni@redhat.com,
	paulb@nvidia.com,
	shuah@kernel.org,
	stable@vger.kernel.org,
	tgraf@suug.ch,
	willemb@google.com,
	zoltan.kiss@citrix.com
Subject: [PATCH net v9 0/4] net: openvswitch: fix a feature leak on a failed change
Date: Thu, 24 Dec 2026 01:52:42 -0500
Message-ID: <20261224065246.3615325-1-houminxi@gmail.com>
X-Mailer: git-send-email 2.56.1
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

A failed OVS_DP_CMD_SET can still record user features without taking
the tc skb extension reference that OVS_DP_F_TC_RECIRC_SHARING holds.
Separately, an upcall can pad a non-linear skb if two reads of
user_features disagree on OVS_DP_F_UNALIGNED.

Patch 1 reads user_features once for the upcall. Patch 2 updates user
features only after the fallible per-CPU port-ID update and keeps the
recirc bit and its reference in sync through one setter, including the
new_vport() failure and old-version OVS_DP_CMD_NEW paths. Patch 3 moves
the remaining three lockless reads to READ_ONCE() and updates the
locking comments, split out as its own patch. Patch 4 adds set-dp and
the regression tests.

Paolo's v8 2/3 review asked for a separate _ONCE() patch, plain loads
under ovs_mutex with WRITE_ONCE() on writes, and reverse Christmas tree
locals. The setter and clear helper in patch 2 already use plain loads
and sorted locals. Patch 3 is a separate patch in this series rather
than a standalone cherry-pick, since it relies on patch 2's helper and
datapath.h text.

Link: https://lore.kernel.org/r/ec046c91-279b-410c-8bdc-1a08869fea38@redhat.com

The failed SET was reproduced on the unfixed kernel. The upcall race
was not triggered on a running kernel. Readback tests check
user_features, not the internal static-key counter. The kernel and
modules were built and tested in a virtme-ng guest on net main
c7e9456f54e0: all 22 selftests passed, including dp_features,
dp_features_recirc and runner_helpers. bash -n, py_compile, shellcheck
(no new warnings or errors) and checkpatch.pl (--strict
--max-line-length=80, 0 errors and 0 warnings) also passed.

Sashiko's Low review items on v8 and Paolo's review mail were the inputs
for this version. An LLM coding assistant helped draft and review the
code, selftests and messages, and ran the build and selftests. Review of
the final patches and DCO sign-off are by the human submitter.

Signed-off-by: Minxi Hou <houminxi@gmail.com>
---
v9:
- Split the _ONCE() and locking-comment changes out of patch 2 into a
  separate patch 3/4 (Paolo Abeni). Series grows from 3 to 4 patches by
  adding that new patch; the series name and the other three subjects
  are unchanged.
- In patch 2, use plain loads under ovs_mutex and sort setter locals in
  reverse Christmas tree order. Use READ_ONCE() only on lockless
  readers.
- In test_dp_features_recirc(), test rejected 0xc sets with recirc clear
  and set instead of setting dispatch only with recirc set.
- Do not register datapath deletion when add-dp fails, and propagate
  cleanup-registration errors. Run SKIP cleanup for all sandboxes via
  ovs_cleanup_sandbox(), failing the test if cleanup fails, and drop the
  per-test manual ovs_exit_sig() calls on skip paths. Keep suite exit
  status as SKIP when only the helper test can run.
- Add the host-only runner_helpers test for the runner changes.
- Rebase on net main c7e9456f54e0.

v8: https://lore.kernel.org/netdev/20261216104013.2701388-1-houminxi@gmail.com/
- Shorten the comments and commit messages following Aaron Conole's
  review. Use ovs_fail() for test diagnostics and fold the feature
  lookup into the check.

v7: https://lore.kernel.org/netdev/20261127173039.ovs-features-v7-1-houminxi@gmail.com/
- Clarify the upcall and reference counting comments. Propagate the
  add-dp exit status in ovs_add_dp().

v6: https://lore.kernel.org/netdev/20261124145033.627044-1-houminxi@gmail.com/
- Split the upcall fix into a separate patch with its own Fixes tag.

v5: https://lore.kernel.org/netdev/20261118065435.2367014-1-houminxi@gmail.com/
- Use an empty per-cpu-pids attribute to test a rejected SET.

v4: https://lore.kernel.org/netdev/20261115163134.3202677-1-houminxi@gmail.com/
- Report test failures outside the sandbox log.

v3: https://lore.kernel.org/netdev/20261110174651.972936-1-houminxi@gmail.com/
- Use one setter for the feature bits and split out the recirc test.

v2: https://lore.kernel.org/netdev/20261108123424.2825403-1-houminxi@gmail.com/
- Skip the recirc check only on EOPNOTSUPP and update the test config.

v1: https://lore.kernel.org/netdev/20261107113403.797779-1-houminxi@gmail.com/
- Initial version: failed SET feature update fix and selftests.

Minxi Hou (4):
  net: openvswitch: read the datapath features once when sending an
    upcall
  net: openvswitch: do not record user features when the change fails
  net: openvswitch: annotate lockless user feature readers
  selftests/net/openvswitch: check that a failed set keeps the features

 net/openvswitch/actions.c                     |   2 +-
 net/openvswitch/datapath.c                    |  66 ++-
 net/openvswitch/datapath.h                    |   6 +-
 net/openvswitch/vport.c                       |   2 +-
 .../testing/selftests/net/openvswitch/config  |   3 +
 .../selftests/net/openvswitch/openvswitch.sh  | 497 ++++++++++++++++--
 .../selftests/net/openvswitch/ovs-dpctl.py    |  67 +++
 7 files changed, 592 insertions(+), 51 deletions(-)


base-commit: c7e9456f54e0ca943a63b627386add955565b9fb
-- 
2.56.1

